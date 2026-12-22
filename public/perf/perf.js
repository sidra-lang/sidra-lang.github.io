// Sidra Build & Runtime Performance v2 — Pure Static 2x2 SVG Grid + Dual-Track History

const $ = (sel) => document.querySelector(sel);
const $$ = (sel) => [...document.querySelectorAll(sel)];
const SVG_NS = "http://www.w3.org/2000/svg";

const state = {
  tracks: {
    ci: null,
    history: null,
  },
  activeTrack: "ci",
  range: "all", // "15" | "30" | "all"
};

// ---- Shared Theme Toggle (localStorage "sidra-theme") ----
const themeToggleBtn = $("#theme-toggle");
const themeLabelEl = $("#theme-label");

function applyTheme(theme) {
  document.documentElement.setAttribute("data-theme", theme);
  if (themeLabelEl) themeLabelEl.textContent = theme === "dark" ? "Light" : "Dark";
  try {
    localStorage.setItem("sidra-theme", theme);
  } catch {}
}

(() => {
  let saved = "light";
  try {
    saved = localStorage.getItem("sidra-theme") || "light";
  } catch {}
  applyTheme(saved);
})();

if (themeToggleBtn) {
  themeToggleBtn.addEventListener("click", () => {
    const cur = document.documentElement.getAttribute("data-theme") || "light";
    applyTheme(cur === "dark" ? "light" : "dark");
    render();
  });
}

// ---- Formatting Helpers ----
function fmtInt(n) {
  if (n == null || Number.isNaN(n)) return "—";
  return Math.round(n).toLocaleString("en-US");
}

function fmtNum(n, digits = 1) {
  if (n == null || Number.isNaN(n)) return "—";
  return Number(n).toLocaleString("en-US", {
    minimumFractionDigits: digits,
    maximumFractionDigits: digits,
  });
}

function fmtDate(iso) {
  return iso ? iso.slice(0, 10) : "—";
}

function fmtDateShort(iso) {
  return iso ? iso.slice(5, 10) : "";
}

function esc(s) {
  return String(s ?? "")
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
}

function svgEl(tag, attrs = {}, text = null) {
  const el = document.createElementNS(SVG_NS, tag);
  for (const [k, v] of Object.entries(attrs)) {
    if (v !== null && v !== undefined) el.setAttribute(k, String(v));
  }
  if (text !== null) el.textContent = text;
  return el;
}

function niceTicks(minVal, maxVal, count = 4) {
  if (!Number.isFinite(maxVal) || maxVal <= minVal) maxVal = minVal + 1;
  const span = maxVal - minVal;
  const rawStep = span / count;
  const pow = Math.pow(10, Math.floor(Math.log10(rawStep)));
  const norm = rawStep / pow;
  const niceNorm = norm <= 1 ? 1 : norm <= 2 ? 2 : norm <= 5 ? 5 : 10;
  const step = niceNorm * pow;
  const lo = Math.floor(minVal / step) * step;
  const hi = Math.ceil(maxVal / step) * step;
  const ticks = [];
  for (let v = lo; v <= hi + step * 0.001; v += step) {
    ticks.push(Number(v.toPrecision(10)));
  }
  return { min: lo, max: hi, ticks };
}

function formatDeltaHtml(cur, prev, higherBetter = false, neutral = false) {
  if (cur == null || prev == null || prev === 0) return { html: "", cls: "delta-flat" };
  const pct = ((cur - prev) / prev) * 100;
  if (Math.abs(pct) < 0.05) return { html: "0.0%", cls: "delta-flat" };
  const sign = pct > 0 ? "+" : "";
  const arrow = pct > 0 ? "↑" : "↓";
  if (neutral) return { html: `${arrow} ${sign}${fmtNum(pct, 1)}%`, cls: "delta-flat" };
  const good = higherBetter ? pct > 0 : pct < 0;
  return {
    html: `${arrow} ${sign}${fmtNum(pct, 1)}%`,
    cls: good ? "delta-good" : "delta-bad",
  };
}

function runnerSwitchKind(cur, prev) {
  if (!prev) return null;
  if (cur.cpu_model && prev.cpu_model && cur.cpu_model !== prev.cpu_model) return "cpu";
  if (cur.run_url && prev.run_url && cur.run_url !== prev.run_url) return "run";
  return null;
}

function hasNotableJump(cur, prev, seriesList, threshold = 0.1) {
  if (!prev) return false;
  if (
    cur.bench_calib_ms != null &&
    prev.bench_calib_ms != null &&
    prev.bench_calib_ms > 0 &&
    Math.abs(cur.bench_calib_ms - prev.bench_calib_ms) / prev.bench_calib_ms >= 0.06
  ) {
    return true;
  }
  for (const s of seriesList) {
    if (s.neutral) continue;
    const cv = s.get(cur);
    const pv = s.get(prev);
    if (cv != null && pv != null && pv > 0 && Math.abs(cv - pv) / pv >= threshold) {
      return true;
    }
  }
  return false;
}

function getActiveData() {
  return state.tracks[state.activeTrack] || { entries: [] };
}

function getVisibleEntries() {
  const entries = getActiveData().entries || [];
  if (state.range === "15") return entries.slice(-15);
  if (state.range === "30") return entries.slice(-30);
  return entries;
}

// ---- Render Header & Compact KPI Strip ----
function renderMetaAndKpis(entries) {
  const track = getActiveData();
  const runnerEl = $("#meta-runner");
  const updated = track.updated_at ? ` · Updated ${track.updated_at.slice(0, 10)}` : "";
  runnerEl.textContent = `${track.runner || "—"}${updated}`;

  const bfCount = state.tracks.history?.entries?.length ?? 0;
  const ciCount = state.tracks.ci?.entries?.length ?? 0;
  $("#cnt-backfill").textContent = bfCount ? `(${bfCount})` : "";
  $("#cnt-ci").textContent = `(${ciCount})`;

  if (!entries.length) {
    for (const id of ["kpi-wall", "kpi-lps", "kpi-rss", "kpi-size", "kpi-gc"]) {
      $(`#${id}`).textContent = "—";
      $(`#${id}-delta`).textContent = "";
      $(`#${id}-sub`).textContent = "No runs recorded";
    }
    return;
  }

  const cur = entries[entries.length - 1];
  const prev = entries.length >= 2 ? entries[entries.length - 2] : null;
  const first = entries[0];

  // 1. Wall Time
  $("#kpi-wall").innerHTML = cur.wall_s != null ? `${fmtNum(cur.wall_s, cur.wall_s < 10 ? 2 : 1)}<span class="kpi-unit">s</span>` : "—";
  const dWall = formatDeltaHtml(cur.wall_s, prev?.wall_s, false);
  $("#kpi-wall-delta").className = `kpi-delta ${dWall.cls}`;
  $("#kpi-wall-delta").textContent = dWall.html;
  $("#kpi-wall-sub").textContent = `${cur.short_sha} · ${fmtInt(cur.src_loc)} LOC`;

  // 2. Throughput
  $("#kpi-lps").innerHTML = cur.loc_per_sec != null ? `${fmtInt(cur.loc_per_sec)}<span class="kpi-unit">LOC/s</span>` : "—";
  const dLps = formatDeltaHtml(cur.loc_per_sec, prev?.loc_per_sec, true);
  $("#kpi-lps-delta").className = `kpi-delta ${dLps.cls}`;
  $("#kpi-lps-delta").textContent = dLps.html;
  const multFirst = first?.loc_per_sec && cur.loc_per_sec && entries.length > 1 ? cur.loc_per_sec / first.loc_per_sec : null;
  $("#kpi-lps-sub").textContent = multFirst ? `${fmtNum(multFirst, 1)}× vs range start` : "Baseline run";

  // 3. Peak RSS
  $("#kpi-rss").innerHTML = cur.peak_rss_mib != null ? `${fmtInt(cur.peak_rss_mib)}<span class="kpi-unit">MiB</span>` : "—";
  const dRss = formatDeltaHtml(cur.peak_rss_mib, prev?.peak_rss_mib, false);
  $("#kpi-rss-delta").className = `kpi-delta ${dRss.cls}`;
  $("#kpi-rss-delta").textContent = dRss.html;
  $("#kpi-rss-sub").textContent = cur.peak_footprint_mib != null ? `Footprint ${fmtInt(cur.peak_footprint_mib)} MiB` : "Linux /usr/bin/time -v";

  // 4. Binary / IR
  $("#kpi-size").innerHTML =
    cur.binary_mib != null
      ? `${fmtNum(cur.binary_mib, 1)}<span class="kpi-unit">/ ${cur.ir_mib != null ? fmtNum(cur.ir_mib, 1) : "—"} MiB</span>`
      : "—";
  const dIr = formatDeltaHtml(cur.ir_mib, prev?.ir_mib, false);
  $("#kpi-size-delta").className = `kpi-delta ${dIr.cls}`;
  $("#kpi-size-delta").textContent = dIr.html;
  $("#kpi-size-sub").textContent = cur.runtime_kib != null ? `Runtime ${fmtInt(cur.runtime_kib)} KiB` : "—";

  // 5. Runtime GC + parsec
  const gcEntries = entries.filter((e) => e.gc?.short_lived_alloc_ms != null);
  const gCur = gcEntries[gcEntries.length - 1];
  const gPrev = gcEntries.length >= 2 ? gcEntries[gcEntries.length - 2] : null;
  if (gCur) {
    $("#kpi-gc").innerHTML = `${fmtNum(gCur.gc.short_lived_alloc_ms, 1)}<span class="kpi-unit">ms</span>`;
    const dGc = formatDeltaHtml(gCur.gc.short_lived_alloc_ms, gPrev?.gc?.short_lived_alloc_ms, false);
    $("#kpi-gc-delta").className = `kpi-delta ${dGc.cls}`;
    $("#kpi-gc-delta").textContent = dGc.html;
    const parts = [];
    if (gCur.gc.multicore_par_ms != null) parts.push(`par ${fmtNum(gCur.gc.multicore_par_ms, 1)}ms`);
    if (gCur.parsec_check_ms != null) parts.push(`parsec ${fmtNum(gCur.parsec_check_ms, 1)}ms`);
    $("#kpi-gc-sub").textContent = parts.join(" · ") || "bench_gc short-lived";
  } else {
    $("#kpi-gc").textContent = "—";
    $("#kpi-gc-delta").textContent = "";
    $("#kpi-gc-sub").textContent = "No GC data in range";
  }
}

// ---- Reusable Crisp Flat SVG Line Chart (Supports Single or Dual Y-Axis) ----
function renderLineChart(containerSel, entries, config) {
  const stage = $(containerSel);
  const tooltip = stage.querySelector(".chart-tooltip");
  stage.querySelectorAll("svg, .chart-empty").forEach((n) => n.remove());

  const leftSeries = config.series.filter((s) => (s.axis || "left") === "left");
  const rightSeries = config.series.filter((s) => s.axis === "right");
  const hasRight = rightSeries.length > 0 && rightSeries.some((s) => entries.some((e) => s.get(e) != null));

  const validLeftVals = leftSeries.flatMap((s) => entries.map((e) => s.get(e)).filter((v) => v != null));
  const validRightVals = rightSeries.flatMap((s) => entries.map((e) => s.get(e)).filter((v) => v != null));

  if (entries.length === 0 || (validLeftVals.length === 0 && validRightVals.length === 0)) {
    const empty = document.createElement("div");
    empty.className = "chart-empty";
    empty.textContent = config.emptyText || "No data yet — waiting for the first CI run or switch track.";
    stage.insertBefore(empty, tooltip);
    return;
  }

  const W = config.width || 580;
  const H = config.height || 248;
  const pad = { top: 14, right: hasRight ? 54 : 18, bottom: 32, left: 52 };
  const plotW = W - pad.left - pad.right;
  const plotH = H - pad.top - pad.bottom;

  const yLeft = niceTicks(0, Math.max(...(validLeftVals.length ? validLeftVals : [1])) * 1.12, 4);
  const yRight = hasRight
    ? niceTicks(0, Math.max(...validRightVals) * 1.12, 4)
    : null;

  const xPos = (i) =>
    entries.length === 1 ? pad.left + plotW / 2 : pad.left + (i / (entries.length - 1)) * plotW;
  const yPosL = (v) => pad.top + plotH - ((v - yLeft.min) / (yLeft.max - yLeft.min || 1)) * plotH;
  const yPosR = (v) => pad.top + plotH - ((v - yRight.min) / (yRight.max - yRight.min || 1)) * plotH;

  const svg = svgEl("svg", {
    class: "chart-svg",
    viewBox: `0 0 ${W} ${H}`,
    role: "img",
    "aria-label": config.ariaLabel || "Performance chart",
  });

  // Horizontal gridlines & left Y ticks
  for (const tv of yLeft.ticks) {
    const y = yPosL(tv);
    svg.appendChild(svgEl("line", { class: "chart-grid-line", x1: pad.left, x2: W - pad.right, y1: y, y2: y }));
    svg.appendChild(
      svgEl("text", { class: "chart-tick", x: pad.left - 8, y: y + 3.5, "text-anchor": "end" }, config.leftFmt(tv))
    );
  }

  // Right Y ticks (if dual-axis)
  if (hasRight && yRight) {
    for (const tv of yRight.ticks) {
      const y = yPosR(tv);
      svg.appendChild(
        svgEl(
          "text",
          { class: "chart-tick", x: W - pad.right + 8, y: y + 3.5, "text-anchor": "start" },
          config.rightFmt(tv)
        )
      );
    }
  }

  // Bottom baseline
  svg.appendChild(
    svgEl("line", { class: "chart-axis-line", x1: pad.left, x2: W - pad.right, y1: pad.top + plotH, y2: pad.top + plotH })
  );

  // X-axis ticks (4-5 clean non-overlapping labels)
  const xStep = Math.max(1, Math.ceil((entries.length - 1) / 4));
  const lastX = xPos(entries.length - 1);
  entries.forEach((e, i) => {
    const isFirst = i === 0;
    const isLast = i === entries.length - 1;
    if (entries.length === 1 || isFirst || isLast || (i % xStep === 0 && lastX - xPos(i) >= 125)) {
      const x = xPos(i);
      const lbl = e.tag || (e.era === "era1-miko-rs" ? "miko" : `${fmtDateShort(e.date)} ${e.short_sha.slice(0, 5)}`);
      const anchor = entries.length === 1 ? "middle" : isFirst ? "start" : isLast ? "end" : "middle";
      svg.appendChild(svgEl("text", { class: "chart-tick", x, y: pad.top + plotH + 19, "text-anchor": anchor }, lbl));
    }
  });

  // Draw each series path & points
  for (const s of config.series) {
    const useRight = s.axis === "right" && hasRight;
    const yFn = useRight ? yPosR : yPosL;
    const pts = [];
    entries.forEach((e, i) => {
      const v = s.get(e);
      if (v != null) pts.push({ x: xPos(i), y: yFn(v), v, i });
    });
    if (pts.length > 1) {
      const dAttr = pts.map((p, idx) => `${idx === 0 ? "M" : "L"}${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(" ");
      svg.appendChild(
        svgEl("path", {
          d: dAttr,
          fill: "none",
          stroke: s.color,
          "stroke-width": 1.9,
          "stroke-dasharray": s.dashed ? "4 3" : null,
          "stroke-linejoin": "round",
          "stroke-linecap": "round",
        })
      );
    }
    for (const p of pts) {
      svg.appendChild(
        svgEl("circle", {
          cx: p.x,
          cy: p.y,
          r: entries.length <= 3 ? 4.2 : 2.6,
          fill: s.color,
          stroke: "var(--bg)",
          "stroke-width": 1.2,
        })
      );
      if (entries.length === 1) {
        svg.appendChild(
          svgEl(
            "text",
            { class: "chart-tick", x: p.x + 8, y: p.y + 3, fill: s.color, "font-weight": 500 },
            `${s.name}: ${s.fmt(p.v)}`
          )
        );
      }
    }
  }

  // Subtle vertical marker on timing charts where runner changed & value jumped
  if (config.markRunnerSwitch && entries.length > 1) {
    for (let i = 1; i < entries.length; i++) {
      const sw = runnerSwitchKind(entries[i], entries[i - 1]);
      if (sw === "cpu" || (sw === "run" && hasNotableJump(entries[i], entries[i - 1], config.series))) {
        const sx = (xPos(i - 1) + xPos(i)) / 2;
        svg.appendChild(
          svgEl("line", {
            class: "chart-switch-line",
            x1: sx,
            x2: sx,
            y1: pad.top,
            y2: pad.top + plotH,
          })
        );
      }
    }
  }

  // Hover crosshair + invisible vertical bands
  const crosshair = svgEl("line", {
    class: "chart-crosshair",
    x1: 0,
    x2: 0,
    y1: pad.top,
    y2: pad.top + plotH,
    style: "display:none",
  });
  svg.appendChild(crosshair);

  const colW = entries.length > 1 ? plotW / (entries.length - 1) : plotW;
  entries.forEach((e, i) => {
    const cx = xPos(i);
    const band = svgEl("rect", {
      x: Math.max(pad.left, cx - colW / 2),
      y: pad.top,
      width: colW,
      height: plotH,
      fill: "transparent",
      style: "cursor:crosshair",
    });
    band.addEventListener("mouseenter", () => {
      crosshair.setAttribute("x1", cx);
      crosshair.setAttribute("x2", cx);
      crosshair.style.display = "block";

      const prev = i > 0 ? entries[i - 1] : null;
      const rows = config.series
        .map((s) => {
          const v = s.get(e);
          if (v == null) return "";
          const pv = prev ? s.get(prev) : null;
          const d = formatDeltaHtml(v, pv, !!s.higherBetter, !!s.neutral);
          const dSpan = d.html ? ` <span class="${d.cls}" style="font-size:10.5px">${d.html}</span>` : "";
          return `<span class="tt-k" style="color:${s.color}">${esc(s.name)}</span><span class="tt-v">${esc(s.fmt(v))}${dSpan}</span>`;
        })
        .filter(Boolean)
        .join("");

      const sw = runnerSwitchKind(e, prev);
      const jumped = hasNotableJump(e, prev, config.series);
      const showSwitchTag = sw === "cpu" || (sw === "run" && jumped);
      const runnerParts = [];
      if (e.cpu_model) runnerParts.push(esc(e.cpu_model));
      if (e.bench_calib_ms != null) runnerParts.push(`calib ${esc(fmtNum(e.bench_calib_ms, 1))} ms`);
      const runnerHtml =
        runnerParts.length || showSwitchTag
          ? `<div class="tt-runner"><span>${runnerParts.join(" · ")}</span>${
              showSwitchTag ? `<span class="tt-switch">${sw === "cpu" ? "cpu change" : "runner switch"}</span>` : ""
            }</div>`
          : "";

      tooltip.innerHTML = `
        <div class="tt-head">
          <span class="tt-sha">${esc(e.short_sha)}${e.tag ? " · " + esc(e.tag) : ""}</span>
          <span class="tt-date">${esc(fmtDate(e.date))}</span>
        </div>
        <div class="tt-msg">${esc(e.milestone || e.subject)}</div>
        <div class="tt-grid">${rows}</div>
        ${runnerHtml}
      `;
      tooltip.classList.add("visible");

      const rect = svg.getBoundingClientRect();
      const px = (cx / W) * rect.width;
      const tipW = tooltip.offsetWidth || 230;
      tooltip.style.left = `${px + 12 + tipW > rect.width ? Math.max(2, px - tipW - 12) : px + 12}px`;
      tooltip.style.top = `8px`;
    });
    band.addEventListener("mouseleave", () => {
      crosshair.style.display = "none";
      tooltip.classList.remove("visible");
    });
    svg.appendChild(band);
  });

  stage.insertBefore(svg, tooltip);
}

// ---- Render All 4 Charts ----
function renderCharts(entries) {
  // 1. Wall Time & Throughput (Dual-Axis)
  renderLineChart("#chart-speed", entries, {
    ariaLabel: "Self-compile wall time and throughput",
    markRunnerSwitch: true,
    leftFmt: (v) => `${fmtNum(v, v < 10 ? 1 : 0)}s`,
    rightFmt: (v) => (v >= 1000 ? `${fmtNum(v / 1000, v >= 10000 ? 0 : 1)}k` : fmtInt(v)),
    series: [
      {
        name: "Wall Time",
        axis: "left",
        color: "#C93D26",
        higherBetter: false,
        get: (e) => e.wall_s,
        fmt: (v) => `${fmtNum(v, v < 10 ? 2 : 1)} s`,
      },
      {
        name: "Throughput",
        axis: "right",
        color: "#2A7B6F",
        higherBetter: true,
        get: (e) => e.loc_per_sec,
        fmt: (v) => `${fmtInt(v)} LOC/s`,
      },
    ],
  });

  // 2. Peak RSS & Footprint
  const hasFoot = entries.some((e) => e.peak_footprint_mib != null);
  $("#leg-footprint").style.display = hasFoot ? "inline-flex" : "none";
  renderLineChart("#chart-mem", entries, {
    ariaLabel: "Compiler peak RSS and memory footprint",
    leftFmt: (v) => `${fmtInt(v)}`,
    series: [
      {
        name: "Peak RSS",
        axis: "left",
        color: "#3B66A8",
        higherBetter: false,
        get: (e) => e.peak_rss_mib,
        fmt: (v) => `${fmtInt(v)} MiB`,
      },
      ...(hasFoot
        ? [
            {
              name: "Footprint",
              axis: "left",
              color: "#8E887F",
              dashed: true,
              higherBetter: false,
              get: (e) => e.peak_footprint_mib,
              fmt: (v) => `${fmtInt(v)} MiB`,
            },
          ]
        : []),
    ],
  });

  // 3. Artifact Sizes (Binary / LLVM IR / Runtime)
  renderLineChart("#chart-size", entries, {
    ariaLabel: "Compiler binary, LLVM IR, and runtime archive sizes",
    leftFmt: (v) => `${fmtNum(v, v < 10 ? 1 : 0)}M`,
    rightFmt: (v) => `${fmtInt(v)}K`,
    series: [
      {
        name: "LLVM IR",
        axis: "left",
        color: "#5C6B73",
        higherBetter: false,
        get: (e) => e.ir_mib,
        fmt: (v) => `${fmtNum(v, 1)} MiB`,
      },
      {
        name: "Binary",
        axis: "left",
        color: "#C93D26",
        higherBetter: false,
        get: (e) => e.binary_mib,
        fmt: (v) => `${fmtNum(v, 2)} MiB`,
      },
      {
        name: "Runtime",
        axis: "right",
        color: "#7E5296",
        dashed: true,
        higherBetter: false,
        get: (e) => e.runtime_kib,
        fmt: (v) => `${fmtInt(v)} KiB`,
      },
    ],
  });

  // 4. Runtime GC & Frozen parsec Check (ms)
  const gcEntries = entries.filter((e) => e.gc != null || e.parsec_check_ms != null);
  renderLineChart("#chart-gc", gcEntries, {
    ariaLabel: "Runtime GC and parsec check wall times",
    markRunnerSwitch: true,
    leftFmt: (v) => `${fmtInt(v)}ms`,
    emptyText: "No GC / parsec measurements in this range (tracked from v0.6.0 .sdr onward).",
    series: [
      {
        name: "GC short-lived",
        axis: "left",
        color: "#C93D26",
        higherBetter: false,
        get: (e) => e.gc?.short_lived_alloc_ms ?? null,
        fmt: (v) => `${fmtNum(v, 1)} ms`,
      },
      {
        name: "GC large graph",
        axis: "left",
        color: "#2A7B6F",
        higherBetter: false,
        get: (e) => e.gc?.large_graph_traverse_ms ?? null,
        fmt: (v) => `${fmtNum(v, 1)} ms`,
      },
      {
        name: "GC multicore",
        axis: "left",
        color: "#7E5296",
        higherBetter: false,
        get: (e) => e.gc?.multicore_par_ms ?? null,
        fmt: (v) => `${fmtNum(v, 1)} ms`,
      },
      {
        name: "parsec check",
        axis: "left",
        color: "#3B66A8",
        dashed: true,
        higherBetter: false,
        get: (e) => e.parsec_check_ms ?? null,
        fmt: (v) => `${fmtNum(v, 1)} ms`,
      },
    ],
  });

  // 5. Codebase LOC Breakdown (Compiler / Tests / Stdlib / Runtime / Formal Lean 4)
  renderLocSection(entries);
}

function renderLocSection(entries) {
  const sumEl = $("#loc-summary");
  const defs = [
    { key: "src_loc", label: "Compiler src/", color: "#C93D26" },
    { key: "test_loc", label: "Tests", color: "#2A7B6F" },
    { key: "stdlib_loc", label: "Stdlib", color: "#3B66A8" },
    { key: "runtime_loc", label: "Runtime", color: "#7E5296" },
    { key: "formal_loc", label: "Formal Lean 4", color: "#8E887F", dashed: true },
  ];

  const locEntries = entries.filter((e) => defs.some((d) => e[d.key] != null));
  if (!locEntries.length) {
    sumEl.innerHTML = "";
  } else {
    const cur = locEntries[locEntries.length - 1];
    const first = locEntries[0];
    const totalOf = (e) => {
      const vals = defs.map((d) => e[d.key]).filter((v) => v != null);
      return vals.length > 1 ? vals.reduce((a, b) => a + b, 0) : null;
    };
    const peakOf = (fn) => {
      let best = null;
      for (const e of locEntries) {
        const v = fn(e);
        if (v != null && (best == null || v > best)) best = v;
      }
      return best;
    };
    const subText = (curVal, peakVal, firstVal) => {
      if (curVal == null) return "Not tracked";
      if (peakVal != null && peakVal > 0 && curVal < peakVal) {
        const pct = ((curVal - peakVal) / peakVal) * 100;
        return `${fmtNum(pct, 1)}% vs peak ${fmtInt(peakVal)}`;
      }
      if (firstVal != null && firstVal > 0 && locEntries.length > 1 && curVal !== firstVal) {
        const diff = curVal - firstVal;
        return `${diff > 0 ? "+" : ""}${fmtInt(diff)} in range`;
      }
      return locEntries.length > 1 ? "At range peak" : "Baseline";
    };

    const cards = defs.map((d) => {
      const v = cur[d.key];
      const sw = d.dashed
        ? `<span class="loc-swatch" style="border-top:2px dashed ${d.color};height:0"></span>`
        : `<span class="loc-swatch" style="background:${d.color}"></span>`;
      return `<div class="loc-stat">
        <div class="loc-stat-label">${sw}${esc(d.label)}</div>
        <div class="loc-stat-val">${v != null ? fmtInt(v) : "—"}</div>
        <div class="loc-stat-sub">${esc(subText(v, peakOf((e) => e[d.key]), first[d.key]))}</div>
      </div>`;
    });

    const curTot = totalOf(cur);
    const firstTot = totalOf(first);
    const peakTot = peakOf(totalOf);
    cards.push(`<div class="loc-stat">
      <div class="loc-stat-label">Total Tracked</div>
      <div class="loc-stat-val">${curTot != null ? fmtInt(curTot) : "—"}</div>
      <div class="loc-stat-sub">${esc(curTot != null ? subText(curTot, peakTot, firstTot) : "src_loc only")}</div>
    </div>`);
    sumEl.innerHTML = cards.join("");
  }

  renderLineChart("#chart-loc", locEntries, {
    width: 1180,
    height: 230,
    ariaLabel: "Codebase lines of code trends",
    leftFmt: (v) => (v >= 1000 ? `${fmtNum(v / 1000, v >= 10000 ? 0 : 1)}k` : fmtInt(v)),
    emptyText: "No LOC breakdown recorded in this track yet.",
    series: defs.map((d) => ({
      name: d.label,
      axis: "left",
      color: d.color,
      dashed: !!d.dashed,
      neutral: true,
      get: (e) => e[d.key] ?? null,
      fmt: (v) => `${fmtInt(v)} LOC`,
    })),
  });
}

// ---- Render Commit History Table ----
function renderRunsTable(entries) {
  const track = getActiveData();
  const total = (track.entries || []).length;
  $("#runs-count-note").textContent =
    entries.length === total ? `${total} runs (newest first)` : `Showing latest ${entries.length} of ${total} runs`;

  const tbody = $("#runs-body");
  if (!entries.length) {
    tbody.innerHTML = `<tr><td colspan="11" style="padding:28px 0;text-align:center;color:var(--muted)">No CI runs recorded yet — trigger <code>perf-track.yml</code> manually or wait for the scheduled run.</td></tr>`;
  } else {
    tbody.innerHTML = [...entries]
      .reverse()
      .map((e) => {
        const repo = e.repo || "sidra-lang/sidra.sdr";
        const commitUrl = `https://github.com/${repo}/commit/${e.sha}`;
        const tagHtml = e.tag ? `<span class="tag-inline">${esc(e.tag)}</span>` : "";
        const msg = e.subject || e.milestone || "";
        const isCi = e.trigger && e.trigger !== "backfill";
        const gcTxt =
          e.gc?.short_lived_alloc_ms != null
            ? `${fmtNum(e.gc.short_lived_alloc_ms, 0)} / ${e.gc.multicore_par_ms != null ? fmtNum(e.gc.multicore_par_ms, 0) : "—"} ms`
            : "—";
        const binIrTxt =
          e.binary_mib != null
            ? `${fmtNum(e.binary_mib, 1)} / ${e.ir_mib != null ? fmtNum(e.ir_mib, 1) : "—"} M`
            : "—";
        const runHtml = e.run_url
          ? `<a class="sha-link" href="${esc(e.run_url)}" target="_blank" rel="noreferrer">Run ↗</a>`
          : "—";

        return `<tr>
          <td><a class="sha-link" href="${commitUrl}" target="_blank" rel="noreferrer">${esc(e.short_sha)}</a>${tagHtml}</td>
          <td class="msg-cell" title="${esc(msg)}">${esc(msg)}</td>
          <td>${esc(fmtDate(e.date))}</td>
          <td><span class="trigger-txt${isCi ? " ci" : ""}">${esc(e.trigger || "backfill")}</span></td>
          <td class="num"><strong>${e.wall_s != null ? fmtNum(e.wall_s, e.wall_s < 10 ? 2 : 1) + " s" : "—"}</strong></td>
          <td class="num">${e.loc_per_sec != null ? fmtInt(e.loc_per_sec) : "—"}</td>
          <td class="num">${e.peak_rss_mib != null ? fmtInt(e.peak_rss_mib) + " MiB" : "—"}</td>
          <td class="num">${binIrTxt}</td>
          <td class="num">${gcTxt}</td>
          <td class="num">${e.parsec_check_ms != null ? fmtNum(e.parsec_check_ms, 1) + " ms" : "—"}</td>
          <td class="num">${runHtml}</td>
        </tr>`;
      })
      .join("");
  }

  $("#origin-footnote").innerHTML = `
    <span>${esc(track.origin_note || "")}</span>
    <span><a href="https://github.com/sidra-lang/sidra-lang.github.io/blob/main/.github/workflows/perf-track.yml" target="_blank" rel="noreferrer">perf-track.yml ↗</a></span>
  `;
}

function render() {
  const entries = getVisibleEntries();
  renderMetaAndKpis(entries);
  renderCharts(entries);
  renderRunsTable(entries);
}

// ---- Wire Controls ----
function syncTrackTabs() {
  $$("[data-track]").forEach((b) => {
    const act = b.dataset.track === state.activeTrack;
    b.classList.toggle("active", act);
    b.setAttribute("aria-selected", String(act));
  });
}

function wireControls() {
  $$("[data-track]").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.activeTrack = btn.dataset.track;
      syncTrackTabs();
      try {
        const url = new URL(location.href);
        if (state.activeTrack === "ci") url.searchParams.delete("track");
        else url.searchParams.set("track", "history");
        history.replaceState(null, "", url.pathname + url.search);
      } catch {}
      render();
    });
  });

  $$("[data-range]").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.range = btn.dataset.range;
      $$("[data-range]").forEach((b) => b.classList.toggle("active", b === btn));
      render();
    });
  });
}

// ---- Boot ----
async function init() {
  wireControls();
  const [ciResp, bfResp] = await Promise.all([
    fetch("./data/ci-history.json", { cache: "no-store" }).catch(() => null),
    fetch("./data/history.json", { cache: "no-store" }).catch(() => null),
  ]);
  if (ciResp && ciResp.ok) {
    state.tracks.ci = await ciResp.json();
  }
  if (bfResp && bfResp.ok) {
    state.tracks.history = await bfResp.json();
  }
  // Default to CI track; support ?track=history (or legacy ?track=backfill)
  const params = new URLSearchParams(location.search);
  const t = params.get("track");
  if (t === "history" || t === "backfill") {
    state.activeTrack = "history";
  } else {
    state.activeTrack = "ci";
  }
  syncTrackTabs();
  render();
}

init();
