// Sidra Performance Tracker — Pure Static Interactive Visualization (Zero Dependencies)

const $ = (sel) => document.querySelector(sel);
const $$ = (sel) => [...document.querySelectorAll(sel)];

const SVG_NS = "http://www.w3.org/2000/svg";

// Solid, flat editorial palette for eras & multi-series charts (light + dark friendly)
const ERA_COLORS = {
  "era0-geisha-hs": "#8E887F",
  "era1-miko-rs": "#9E5E24",
  "era2-geisha-self": "#5C6B73",
  "era3-sidra-rename": "#2E7D6F",
  "era4-perf-p0-p4": "#3B66A8",
  "era5-freestanding": "#7E5296",
  "era6-perf-p5-p8": "#C93D26",
};

const GC_SERIES = [
  { key: "short_lived_alloc", label: "Short-lived alloc", color: "#C93D26" },
  { key: "large_graph_traverse", label: "Large graph traverse", color: "#2A7B6F" },
  { key: "large_array_wb", label: "Large array WB", color: "#3B66A8" },
  { key: "streaming_large_rss", label: "Streaming large RSS", color: "#9E5E24" },
  { key: "multicore_par", label: "Multicore parallel", color: "#7E5296" },
];

const state = {
  data: null,
  activeEra: "all",
  metric: "loc_per_sec",
  artifactMetric: "binary_mb",
  compareIds: [], // up to 2 commit ids
  gcMetric: "norm_wall",
  gcHidden: new Set(),
  ecoFilter: "all",
  ecoSort: "check_loc_per_sec",
  ecoSortAsc: false,
  microPkg: "all",
};

// ---- Theme Toggle (shared with main site via localStorage "sidra-theme") ----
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
    if (state.data) renderAllCharts();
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

function fmtSecFromMs(ms) {
  if (ms == null) return "—";
  return `${fmtNum(ms / 1000, ms < 10000 ? 2 : 1)} s`;
}

function fmtNs(ns) {
  if (ns == null) return "—";
  if (ns < 1000) return `${fmtNum(ns, 0)} ns`;
  if (ns < 1_000_000) return `${fmtNum(ns / 1000, 1)} µs`;
  return `${fmtNum(ns / 1_000_000, 2)} ms`;
}

function fmtDateShort(iso) {
  if (!iso) return "";
  return iso.slice(5, 10); // MM-DD
}

function fmtDateFull(iso) {
  if (!iso) return "";
  return iso.slice(0, 10);
}

function escHtml(s) {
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
  if (maxVal <= minVal) maxVal = minVal + 1;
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

function getCompilerMetricSpec() {
  const m = state.metric;
  if (m === "loc_per_sec") {
    return {
      key: "loc_per_sec",
      label: "Self-compile throughput",
      unit: "LOC/s",
      higherBetter: true,
      get: (d) => d.loc_per_sec,
      fmt: (v) => `${fmtInt(v)} LOC/s`,
      tickFmt: (v) => (v >= 1000 ? `${fmtNum(v / 1000, v >= 10000 ? 0 : 1)}k` : fmtInt(v)),
    };
  }
  if (m === "wall_s") {
    return {
      key: "wall_s",
      label: "Self-compile wall time",
      unit: "s",
      higherBetter: false,
      get: (d) => (d.wall_ms != null ? d.wall_ms / 1000 : null),
      fmt: (v) => `${fmtNum(v, v < 10 ? 2 : 1)} s`,
      tickFmt: (v) => `${fmtNum(v, v < 10 ? 1 : 0)}s`,
    };
  }
  if (m === "peak_rss_mb") {
    return {
      key: "peak_rss_mb",
      label: "Peak RSS",
      unit: "MB",
      higherBetter: false,
      get: (d) => d.peak_rss_mb,
      fmt: (v) => `${fmtNum(v, 0)} MB`,
      tickFmt: (v) => `${fmtInt(v)} MB`,
    };
  }
  if (m === "peak_footprint_mb") {
    return {
      key: "peak_footprint_mb",
      label: "Peak memory footprint",
      unit: "MB",
      higherBetter: false,
      get: (d) => d.peak_footprint_mb,
      fmt: (v) => `${fmtNum(v, 0)} MB`,
      tickFmt: (v) => `${fmtInt(v)} MB`,
    };
  }
  // artifacts
  if (state.artifactMetric === "runtime_a_kb") {
    return {
      key: "runtime_a_kb",
      label: "Runtime static archive",
      unit: "KB",
      higherBetter: false,
      get: (d) => d.runtime_a_kb,
      fmt: (v) => `${fmtNum(v, 0)} KB`,
      tickFmt: (v) => `${fmtInt(v)} KB`,
    };
  }
  if (state.artifactMetric === "ir_mb") {
    return {
      key: "ir_mb",
      label: "Emitted LLVM IR (stage3.ll)",
      unit: "MB",
      higherBetter: false,
      get: (d) => (d.ir_kb != null ? d.ir_kb / 1024 : null),
      fmt: (v) => `${fmtNum(v, 1)} MB`,
      tickFmt: (v) => `${fmtNum(v, 0)} MB`,
    };
  }
  return {
    key: "binary_mb",
    label: "Compiler binary size",
    unit: "MB",
    higherBetter: false,
    get: (d) => (d.binary_kb != null ? d.binary_kb / 1024 : null),
    fmt: (v) => `${fmtNum(v, 2)} MB`,
    tickFmt: (v) => `${fmtNum(v, v < 10 ? 1 : 0)} MB`,
  };
}

// ---- Render Header Metadata & Open KPI Strip ----
function renderHeaderAndKpis() {
  const { host, compiler_history: hist, ecosystem: eco, gc_history: gc, generated_at } = state.data;

  const metaParts = [];
  if (host?.cpu) metaParts.push(`${host.cpu} (${host.cores || "?"} cores, ${host.memory_gb || "?"} GB)`);
  if (host?.os) metaParts.push(host.os);
  if (host?.clang) metaParts.push(host.clang.split("(")[0].trim());
  if (host?.llvm) metaParts.push(host.llvm);
  if (hist?.length) metaParts.push(`${hist.length} measured commits · 0 interpolated`);
  if (generated_at) metaParts.push(`Updated ${generated_at.slice(0, 10)}`);
  $("#host-meta").innerHTML = metaParts.map((p) => `<span>${escHtml(p)}</span>`).join("");

  if (!hist || hist.length === 0) return;

  const head = hist[hist.length - 1];
  const miko = hist.find((x) => x.era === "era1-miko-rs");
  const firstSelf = hist.find((x) => x.era === "era2-geisha-self");
  const baseline = firstSelf || hist[0];

  // KPI 1: Self-Compile Throughput
  $("#kpi-lps").innerHTML = `${fmtInt(head.loc_per_sec)}<span class="kpi-unit">LOC/s</span>`;
  const multSelf = baseline?.loc_per_sec ? head.loc_per_sec / baseline.loc_per_sec : null;
  const multMiko = miko?.loc_per_sec ? head.loc_per_sec / miko.loc_per_sec : null;
  const lpsNotes = [];
  if (multSelf) lpsNotes.push(`<span class="delta-good">${fmtNum(multSelf, 1)}×</span> vs first self-host`);
  if (multMiko) lpsNotes.push(`<span class="delta-good">${fmtNum(multMiko, 1)}×</span> vs Rust miko`);
  $("#kpi-lps-sub").innerHTML = lpsNotes.join(" · ");

  // KPI 2: Self-Compile Wall Time
  $("#kpi-wall").innerHTML = `${fmtNum(head.wall_ms / 1000, 2)}<span class="kpi-unit">s</span>`;
  const peakWall = hist.reduce((a, b) => (b.wall_ms > a.wall_ms ? b : a), hist[0]);
  const locGrowth = baseline?.src_loc ? head.src_loc / baseline.src_loc : null;
  $("#kpi-wall-sub").innerHTML =
    `${fmtInt(head.src_loc)} LOC (${locGrowth ? fmtNum(locGrowth, 1) + "×" : ""} code) · peak was ${fmtNum(peakWall.wall_ms / 1000, 1)}s`;

  // KPI 3: Compiler Peak RSS
  $("#kpi-rss").innerHTML = `${fmtInt(head.peak_rss_mb)}<span class="kpi-unit">MB</span>`;
  const peakRss = hist.reduce((a, b) => ((b.peak_rss_mb || 0) > (a.peak_rss_mb || 0) ? b : a), hist[0]);
  const footStr = head.peak_footprint_mb ? `Footprint ${fmtInt(head.peak_footprint_mb)} MB` : "";
  $("#kpi-rss-sub").innerHTML =
    `${footStr}${peakRss.peak_rss_mb > head.peak_rss_mb ? ` · down from ${fmtInt(peakRss.peak_rss_mb)} MB peak` : ""}`;

  // KPI 4: Binary & Runtime Size
  const binMb = head.binary_kb ? head.binary_kb / 1024 : null;
  const rtKb = head.runtime_a_kb;
  $("#kpi-size").innerHTML = `${fmtNum(binMb, 1)}<span class="kpi-unit">MB</span>`;
  const mikoMb = miko?.binary_kb ? miko.binary_kb / 1024 : null;
  const sizeSub = [];
  if (rtKb != null) sizeSub.push(`runtime ${fmtInt(rtKb)} KB`);
  if (mikoMb && binMb) sizeSub.push(`<span class="delta-good">${fmtNum(mikoMb / binMb, 1)}×</span> smaller than miko (${fmtInt(mikoMb)} MB)`);
  $("#kpi-size-sub").innerHTML = sizeSub.join(" · ");

  // KPI 5: Ecosystem Check Median
  const ecoValid = (eco || []).filter((e) => e.check_loc_per_sec > 0);
  if (ecoValid.length > 0) {
    const sortedLps = ecoValid.map((e) => e.check_loc_per_sec).sort((a, b) => a - b);
    const med = sortedLps[Math.floor(sortedLps.length / 2)];
    const totalEcoLoc = eco.reduce((acc, e) => acc + (e.loc || 0), 0);
    $("#kpi-eco").innerHTML = `${fmtInt(med)}<span class="kpi-unit">LOC/s</span>`;
    $("#kpi-eco-sub").innerHTML = `${eco.length} repos · ${fmtInt(totalEcoLoc)} total LOC measured`;
  } else {
    $("#kpi-eco").textContent = "—";
    $("#kpi-eco-sub").textContent = "Pending ecosystem run";
  }
}

// ---- Era Narrative Strip ----
function renderEraStrip() {
  const strip = $("#era-strip");
  const eras = state.data.eras || [];
  const items = [{ id: "all", short: "All Eras", measurable: true }, ...eras];
  strip.innerHTML = items
    .map((e) => {
      const dot =
        e.id !== "all"
          ? `<span class="era-dot" style="background:${ERA_COLORS[e.id] || "var(--muted)"}"></span>`
          : "";
      const active = state.activeEra === e.id ? " active" : "";
      return `<button class="era-tab${active}" data-era="${escHtml(e.id)}" type="button" role="tab" aria-selected="${state.activeEra === e.id}">${dot}${escHtml(e.short)}</button>`;
    })
    .join("");

  strip.querySelectorAll(".era-tab").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.activeEra = btn.dataset.era;
      renderEraStrip();
      renderCompilerChart();
    });
  });

  renderEraCaption();
}

function renderEraCaption() {
  const cap = $("#era-caption");
  const eras = state.data.eras || [];
  if (state.activeEra === "all") {
    const geisha = eras.find((e) => e.id === "era0-geisha-hs");
    cap.innerHTML = `
      <span><strong>Full Lineage (2017 → 2026)</strong> — Origin: <a class="sha-link" href="https://github.com/sidra-lang/Geisha" target="_blank" rel="noreferrer">Geisha</a> (${geisha?.commits || 22} Haskell commits, LLVM 7, archived) → <a class="sha-link" href="https://github.com/sidra-lang/miko" target="_blank" rel="noreferrer">miko</a> (Rust + LLVM 20) → self-hosting <a class="sha-link" href="https://github.com/sidra-lang/sidra.sdr" target="_blank" rel="noreferrer">sidra.sdr</a>.</span>
      <span class="era-span">${state.data.compiler_history.length} measured data points</span>
    `;
    return;
  }
  const era = eras.find((e) => e.id === state.activeEra);
  if (!era) return;
  const repoLink = era.repo
    ? `<a class="sha-link" href="https://github.com/${era.repo}" target="_blank" rel="noreferrer">${era.repo} ↗</a>`
    : "";
  cap.innerHTML = `
    <span><strong>${escHtml(era.label)}</strong> — ${escHtml(era.note)} ${repoLink}</span>
    <span class="era-span">${escHtml(era.span)} · ${escHtml(era.lang)}</span>
  `;
}

// ---- A vs B Comparison Bar ----
function renderCompareBar() {
  const bar = $("#compare-bar");
  const hist = state.data.compiler_history || [];
  if (state.compareIds.length === 0) {
    bar.classList.remove("visible");
    bar.innerHTML = "";
    return;
  }
  const ptA = hist.find((d) => d.id === state.compareIds[0]);
  const ptB = state.compareIds.length === 2 ? hist.find((d) => d.id === state.compareIds[1]) : null;
  if (!ptA) {
    state.compareIds = [];
    bar.classList.remove("visible");
    return;
  }
  bar.classList.add("visible");

  if (!ptB) {
    bar.innerHTML = `
      <div class="compare-endpoints">
        <span class="compare-tag">COMPARE A</span>
        <span class="compare-sha">${escHtml(ptA.short_sha)}</span>
        <span style="color:var(--muted)">(${escHtml(ptA.callout || ptA.tag || fmtDateShort(ptA.date))}) — click a second point on the chart to compare</span>
      </div>
      <button class="compare-clear" id="btn-clear-cmp" type="button">Clear</button>
    `;
  } else {
    const lpsRatio = ptA.loc_per_sec && ptB.loc_per_sec ? ptB.loc_per_sec / ptA.loc_per_sec : null;
    const wallRatio = ptA.wall_ms && ptB.wall_ms ? ptA.wall_ms / ptB.wall_ms : null;
    const rssPct = ptA.peak_rss_mb && ptB.peak_rss_mb ? ((ptB.peak_rss_mb - ptA.peak_rss_mb) / ptA.peak_rss_mb) * 100 : null;
    const binRatio = ptA.binary_kb && ptB.binary_kb ? ptB.binary_kb / ptA.binary_kb : null;
    const locRatio = ptA.src_loc && ptB.src_loc ? ptB.src_loc / ptA.src_loc : null;

    const lpsCls = lpsRatio >= 1 ? "delta-good" : "delta-warn";
    const rssCls = rssPct <= 0 ? "delta-good" : "delta-warn";

    bar.innerHTML = `
      <div class="compare-endpoints">
        <span class="compare-tag">A</span>
        <span class="compare-sha">${escHtml(ptA.short_sha)}</span>
        <span style="color:var(--muted)">→</span>
        <span class="compare-tag">B</span>
        <span class="compare-sha">${escHtml(ptB.short_sha)}</span>
      </div>
      <div class="compare-metrics">
        <span>Throughput <strong class="${lpsCls}">${lpsRatio ? fmtNum(lpsRatio, 2) + "×" : "—"}</strong></span>
        <span>Wall <strong class="${wallRatio >= 1 ? "delta-good" : "delta-warn"}">${fmtSecFromMs(ptA.wall_ms)} → ${fmtSecFromMs(ptB.wall_ms)}</strong></span>
        <span>Peak RSS <strong class="${rssCls}">${rssPct != null ? (rssPct >= 0 ? "+" : "") + fmtNum(rssPct, 1) + "%" : "—"}</strong></span>
        <span>Binary <strong>${ptA.binary_kb ? fmtNum(ptA.binary_kb / 1024, 1) + "M" : "—"} → ${ptB.binary_kb ? fmtNum(ptB.binary_kb / 1024, 1) + "M" : "—"}</strong>${binRatio ? ` (${fmtNum(binRatio, 2)}×)` : ""}</span>
        <span>LOC <strong>${locRatio ? fmtNum(locRatio, 2) + "×" : "—"}</strong></span>
      </div>
      <button class="compare-clear" id="btn-clear-cmp" type="button">Clear</button>
    `;
  }
  $("#btn-clear-cmp")?.addEventListener("click", () => {
    state.compareIds = [];
    renderCompareBar();
    renderCompilerChart();
  });
}

// ---- Main Compiler History SVG Chart ----
function renderCompilerChart() {
  const stage = $("#compiler-chart-stage");
  const tooltip = $("#compiler-tooltip");
  const allPoints = state.data.compiler_history || [];
  const spec = getCompilerMetricSpec();

  // Filter out points that don't have a valid value for this metric (e.g., miko runtime_a_kb is null; binary_mb outlier toggle handled gracefully)
  const visible = allPoints.filter((d) => {
    if (state.activeEra !== "all" && state.activeEra !== "era0-geisha-hs" && d.era !== state.activeEra) {
      return false;
    }
    return spec.get(d) != null;
  });

  // For binary_mb across "all", miko (109 MB) dwarfs self-hosted Sidra (1–8 MB). Keep miko plotted cleanly or note it!
  const countNote = $("#compiler-count-note");
  if (countNote) {
    countNote.textContent = `${visible.length} points shown · ${spec.label}`;
  }

  // Remove old SVG (keep tooltip node)
  stage.querySelectorAll("svg, .loading-state").forEach((n) => n.remove());

  if (visible.length === 0) {
    const empty = document.createElement("div");
    empty.className = "loading-state";
    empty.textContent =
      state.activeEra === "era0-geisha-hs"
        ? "Era 0 (Geisha Haskell, 2017–2018) is archived on LLVM 7 / GHC 8.4 and cannot be executed on modern ARM64. Select All Eras or Era 1+ to inspect measured points."
        : "No measured data points for this filter/metric.";
    stage.insertBefore(empty, tooltip);
    return;
  }

  const W = 1040;
  const H = 350;
  const pad = { top: 38, right: 24, bottom: 42, left: 66 };
  const plotW = W - pad.left - pad.right;
  const plotH = H - pad.top - pad.bottom;

  const vals = visible.map((d) => spec.get(d));
  const yMaxRaw = Math.max(...vals);
  const { min: yMin, max: yMax, ticks: yTicks } = niceTicks(0, yMaxRaw * 1.08, 4);

  const xPos = (i) =>
    visible.length === 1 ? pad.left + plotW / 2 : pad.left + (i / (visible.length - 1)) * plotW;
  const yPos = (v) => pad.top + plotH - ((v - yMin) / (yMax - yMin || 1)) * plotH;

  const svg = svgEl("svg", {
    class: "chart-svg",
    viewBox: `0 0 ${W} ${H}`,
    role: "img",
    "aria-label": `${spec.label} across compiler commits`,
  });

  // Y gridlines & ticks
  for (const tv of yTicks) {
    const y = yPos(tv);
    svg.appendChild(svgEl("line", { class: "chart-grid-line", x1: pad.left, x2: W - pad.right, y1: y, y2: y }));
    svg.appendChild(
      svgEl("text", { class: "chart-tick-label", x: pad.left - 10, y: y + 4, "text-anchor": "end" }, spec.tickFmt(tv))
    );
  }

  // Bottom axis baseline
  svg.appendChild(
    svgEl("line", { class: "chart-axis-line", x1: pad.left, x2: W - pad.right, y1: pad.top + plotH, y2: pad.top + plotH })
  );

  // Subtle vertical inflection callouts (collision-avoided horizontally)
  let lastCalloutX = -999;
  visible.forEach((d, i) => {
    if (!d.callout) return;
    const x = xPos(i);
    if (x - lastCalloutX < 74) return;
    lastCalloutX = x;
    svg.appendChild(
      svgEl("line", { class: "chart-callout-line", x1: x, x2: x, y1: pad.top - 6, y2: pad.top + plotH })
    );
    const anchor = x > W - pad.right - 48 ? "end" : x < pad.left + 40 ? "start" : "middle";
    svg.appendChild(
      svgEl("text", { class: "chart-callout-text", x, y: pad.top - 12, "text-anchor": anchor }, d.callout)
    );
  });

  // X-axis labels (evenly spaced ~6 ticks, collision-free near last tick)
  const xStep = Math.max(1, Math.ceil((visible.length - 1) / 6));
  const lastX = xPos(visible.length - 1);
  visible.forEach((d, i) => {
    const isLast = i === visible.length - 1;
    const isFirst = i === 0;
    if (isFirst || isLast || (i % xStep === 0 && lastX - xPos(i) >= 140)) {
      const x = xPos(i);
      const lbl = d.tag || (d.era === "era1-miko-rs" ? "miko" : `${fmtDateShort(d.date)} · ${d.short_sha.slice(0, 5)}`);
      const anchor = isFirst ? "start" : isLast ? "end" : "middle";
      svg.appendChild(
        svgEl("text", { class: "chart-tick-label", x, y: pad.top + plotH + 22, "text-anchor": anchor }, lbl)
      );
    }
  });

  // Connecting polyline (crisp flat 2px line)
  if (visible.length > 1) {
    const dAttr = visible
      .map((d, i) => `${i === 0 ? "M" : "L"}${xPos(i).toFixed(1)},${yPos(spec.get(d)).toFixed(1)}`)
      .join(" ");
    svg.appendChild(
      svgEl("path", {
        d: dAttr,
        fill: "none",
        stroke: "var(--accent)",
        "stroke-width": 2,
        "stroke-linejoin": "round",
        "stroke-linecap": "round",
      })
    );
  }

  // Hover crosshair line (hidden by default)
  const crosshair = svgEl("line", {
    class: "chart-crosshair",
    x1: 0,
    x2: 0,
    y1: pad.top,
    y2: pad.top + plotH,
    style: "display:none",
  });
  svg.appendChild(crosshair);

  // Data points
  const firstPointVal = spec.get(visible[0]);
  const ptGroup = svgEl("g");
  visible.forEach((d, i) => {
    const cx = xPos(i);
    const cy = yPos(spec.get(d));
    const color = ERA_COLORS[d.era] || "var(--accent)";
    const cmpIdx = state.compareIds.indexOf(d.id);
    const isCmp = cmpIdx !== -1;

    if (isCmp) {
      ptGroup.appendChild(
        svgEl("circle", {
          cx,
          cy,
          r: 8,
          fill: "none",
          stroke: "var(--accent)",
          "stroke-width": 1.8,
        })
      );
      ptGroup.appendChild(
        svgEl(
          "text",
          {
            x: cx,
            y: cy - 12,
            "text-anchor": "middle",
            fill: "var(--accent)",
            "font-size": 11,
            "font-weight": 700,
          },
          cmpIdx === 0 ? "A" : "B"
        )
      );
    }

    const dot = svgEl("circle", {
      class: "chart-point",
      cx,
      cy,
      r: isCmp ? 4.5 : d.callout || d.tag ? 4 : 3.2,
      fill: color,
      stroke: "var(--bg)",
      "stroke-width": 1.5,
    });

    // Invisible larger hit target for effortless hover & click
    const hit = svgEl("circle", {
      cx,
      cy,
      r: 14,
      fill: "transparent",
      style: "cursor:pointer",
    });

    const showTip = () => {
      crosshair.setAttribute("x1", cx);
      crosshair.setAttribute("x2", cx);
      crosshair.style.display = "block";
      dot.setAttribute("r", 5.5);

      const curVal = spec.get(d);
      const prevVal = i > 0 ? spec.get(visible[i - 1]) : null;
      const pctPrev = prevVal ? ((curVal - prevVal) / prevVal) * 100 : null;
      const ratioBase = firstPointVal ? curVal / firstPointVal : null;

      const deltaPrevStr =
        pctPrev != null
          ? `${pctPrev >= 0 ? "+" : ""}${fmtNum(pctPrev, 1)}%`
          : "—";
      const prevGood = pctPrev != null && (spec.higherBetter ? pctPrev >= 0 : pctPrev <= 0);
      const deltaCls = pctPrev == null ? "delta-neutral" : prevGood ? "delta-good" : "delta-warn";

      tooltip.innerHTML = `
        <div class="tt-head">
          <span class="tt-sha">${escHtml(d.short_sha)}${d.tag ? " · " + escHtml(d.tag) : ""}</span>
          <span class="tt-date">${escHtml(fmtDateFull(d.date))}</span>
        </div>
        <div class="tt-note">${escHtml(d.milestone || d.subject)}</div>
        <div class="tt-grid">
          <span class="tt-k">${escHtml(spec.label)}</span>
          <span class="tt-v">${escHtml(spec.fmt(curVal))}</span>
          <span class="tt-k">vs prev commit</span>
          <span class="tt-v ${deltaCls}">${escHtml(deltaPrevStr)}</span>
          <span class="tt-k">vs baseline</span>
          <span class="tt-v">${ratioBase ? fmtNum(ratioBase, 2) + "×" : "—"}</span>
          <span class="tt-k">Compiler LOC</span>
          <span class="tt-v">${fmtInt(d.src_loc)}</span>
          <span class="tt-k">Wall / Peak RSS</span>
          <span class="tt-v">${fmtSecFromMs(d.wall_ms)} · ${d.peak_rss_mb != null ? fmtInt(d.peak_rss_mb) + " MB" : "—"}</span>
          <span class="tt-k">Binary / Runtime</span>
          <span class="tt-v">${d.binary_kb != null ? fmtNum(d.binary_kb / 1024, 1) + " MB" : "—"} · ${d.runtime_a_kb != null ? fmtInt(d.runtime_a_kb) + " KB" : "—"}</span>
        </div>
      `;
      tooltip.classList.add("visible");

      // Position tooltip relative to stage width
      const rect = svg.getBoundingClientRect();
      const px = (cx / W) * rect.width;
      const py = (cy / H) * rect.height;
      const tipW = tooltip.offsetWidth || 250;
      const left = px + 14 + tipW > rect.width ? Math.max(4, px - tipW - 14) : px + 14;
      const top = Math.max(4, Math.min(rect.height - (tooltip.offsetHeight || 160), py - 24));
      tooltip.style.left = `${left}px`;
      tooltip.style.top = `${top}px`;
    };

    const hideTip = () => {
      crosshair.style.display = "none";
      dot.setAttribute("r", isCmp ? 4.5 : d.callout || d.tag ? 4 : 3.2);
      tooltip.classList.remove("visible");
    };

    hit.addEventListener("mouseenter", showTip);
    hit.addEventListener("mouseleave", hideTip);
    hit.addEventListener("click", () => {
      if (state.compareIds.includes(d.id)) {
        state.compareIds = state.compareIds.filter((id) => id !== d.id);
      } else if (state.compareIds.length >= 2) {
        state.compareIds = [d.id];
      } else {
        state.compareIds = [...state.compareIds, d.id];
      }
      renderCompareBar();
      renderCompilerChart();
    });

    ptGroup.appendChild(dot);
    ptGroup.appendChild(hit);
  });
  svg.appendChild(ptGroup);
  stage.insertBefore(svg, tooltip);
}

// ---- GC & Runtime Evolution Chart + Summary Table ----
function renderGcSection() {
  const gc = state.data.gc_history || [];
  const legendEl = $("#gc-legend");
  const stage = $("#gc-chart-stage");
  const tooltip = $("#gc-tooltip");
  const tbody = $("#gc-summary-body");

  stage.querySelectorAll("svg, .loading-state").forEach((n) => n.remove());

  if (gc.length === 0) {
    const el = document.createElement("div");
    el.className = "loading-state";
    el.textContent = "No GC evolution data available.";
    stage.insertBefore(el, tooltip);
    return;
  }

  // Legend toggles
  legendEl.innerHTML = GC_SERIES.map((s) => {
    const muted = state.gcHidden.has(s.key) ? " muted" : "";
    return `<button class="legend-item${muted}" data-gc-key="${s.key}" type="button">
      <span class="legend-swatch" style="background:${s.color}"></span>${escHtml(s.label)}
    </button>`;
  }).join("");

  legendEl.querySelectorAll(".legend-item").forEach((btn) => {
    btn.addEventListener("click", () => {
      const k = btn.dataset.gcKey;
      if (state.gcHidden.has(k)) state.gcHidden.delete(k);
      else if (state.gcHidden.size < GC_SERIES.length - 1) state.gcHidden.add(k);
      renderGcSection();
    });
  });

  const base = gc[0];
  const metric = state.gcMetric;
  const getVal = (entry, skey) => {
    const sc = entry.scenarios?.[skey];
    if (!sc) return null;
    if (metric === "norm_wall") {
      const bVal = base.scenarios?.[skey]?.wall_ms;
      return bVal && sc.wall_ms != null ? sc.wall_ms / bVal : null;
    }
    return sc[metric] ?? null;
  };

  const activeSeries = GC_SERIES.filter((s) => !state.gcHidden.has(s.key));
  const allVals = [];
  for (const s of activeSeries) {
    for (const entry of gc) {
      const v = getVal(entry, s.key);
      if (v != null) allVals.push(v);
    }
  }
  const yMaxRaw = allVals.length ? Math.max(...allVals) : 1;
  const { min: yMin, max: yMax, ticks: yTicks } = niceTicks(0, yMaxRaw * 1.1, 4);

  const W = 1040;
  const H = 300;
  const pad = { top: 20, right: 24, bottom: 42, left: 66 };
  const plotW = W - pad.left - pad.right;
  const plotH = H - pad.top - pad.bottom;

  const xPos = (i) =>
    gc.length === 1 ? pad.left + plotW / 2 : pad.left + (i / (gc.length - 1)) * plotW;
  const yPos = (v) => pad.top + plotH - ((v - yMin) / (yMax - yMin || 1)) * plotH;

  const tickFmt = (v) => {
    if (metric === "norm_wall") return `${fmtNum(v, 2)}×`;
    if (metric === "wall_ms") return `${fmtInt(v)} ms`;
    return `${fmtInt(v)} MB`;
  };

  const svg = svgEl("svg", {
    class: "chart-svg",
    viewBox: `0 0 ${W} ${H}`,
    role: "img",
    "aria-label": "GC and runtime evolution chart",
  });

  for (const tv of yTicks) {
    const y = yPos(tv);
    svg.appendChild(svgEl("line", { class: "chart-grid-line", x1: pad.left, x2: W - pad.right, y1: y, y2: y }));
    svg.appendChild(
      svgEl("text", { class: "chart-tick-label", x: pad.left - 10, y: y + 4, "text-anchor": "end" }, tickFmt(tv))
    );
  }

  // Reference 1.0x baseline in normalized mode
  if (metric === "norm_wall" && 1.0 >= yMin && 1.0 <= yMax) {
    const y1 = yPos(1.0);
    svg.appendChild(
      svgEl("line", {
        x1: pad.left,
        x2: W - pad.right,
        y1,
        y2: y1,
        stroke: "var(--muted)",
        "stroke-width": 1,
        "stroke-dasharray": "4 3",
      })
    );
  }

  svg.appendChild(
    svgEl("line", { class: "chart-axis-line", x1: pad.left, x2: W - pad.right, y1: pad.top + plotH, y2: pad.top + plotH })
  );

  // X ticks
  gc.forEach((entry, i) => {
    const x = xPos(i);
    const anchor = i === 0 ? "start" : i === gc.length - 1 ? "end" : "middle";
    svg.appendChild(
      svgEl("text", { class: "chart-tick-label", x, y: pad.top + plotH + 22, "text-anchor": anchor }, entry.label || entry.short_sha)
    );
  });

  // Lines + dots
  for (const s of activeSeries) {
    const pts = [];
    gc.forEach((entry, i) => {
      const v = getVal(entry, s.key);
      if (v != null) pts.push({ x: xPos(i), y: yPos(v), v, i });
    });
    if (pts.length > 1) {
      const dAttr = pts.map((p, idx) => `${idx === 0 ? "M" : "L"}${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(" ");
      svg.appendChild(
        svgEl("path", {
          d: dAttr,
          fill: "none",
          stroke: s.color,
          "stroke-width": 2,
          "stroke-linejoin": "round",
        })
      );
    }
    for (const p of pts) {
      svg.appendChild(
        svgEl("circle", {
          cx: p.x,
          cy: p.y,
          r: 3.3,
          fill: s.color,
          stroke: "var(--bg)",
          "stroke-width": 1.3,
        })
      );
    }
  }

  // Hover bands per column
  const crosshair = svgEl("line", {
    class: "chart-crosshair",
    x1: 0,
    x2: 0,
    y1: pad.top,
    y2: pad.top + plotH,
    style: "display:none",
  });
  svg.appendChild(crosshair);

  const colW = gc.length > 1 ? plotW / (gc.length - 1) : plotW;
  gc.forEach((entry, i) => {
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
      const rows = activeSeries
        .map((s) => {
          const v = getVal(entry, s.key);
          const raw = entry.scenarios?.[s.key];
          let txt = "—";
          if (v != null) {
            txt =
              metric === "norm_wall"
                ? `${fmtNum(v, 2)}× (${fmtNum(raw.wall_ms, 0)} ms)`
                : metric === "wall_ms"
                ? `${fmtNum(v, 1)} ms`
                : `${fmtNum(v, 1)} MB`;
          }
          return `<span class="tt-k" style="color:${s.color}">${escHtml(s.label)}</span><span class="tt-v">${escHtml(txt)}</span>`;
        })
        .join("");

      tooltip.innerHTML = `
        <div class="tt-head">
          <span class="tt-sha">${escHtml(entry.short_sha)} · ${escHtml(entry.label)}</span>
          <span class="tt-date">${escHtml(fmtDateFull(entry.date))}</span>
        </div>
        <div class="tt-note">${escHtml(entry.milestone || "")}</div>
        <div class="tt-grid">${rows}</div>
      `;
      tooltip.classList.add("visible");
      const rect = svg.getBoundingClientRect();
      const px = (cx / W) * rect.width;
      const tipW = tooltip.offsetWidth || 260;
      tooltip.style.left = `${px + 14 + tipW > rect.width ? Math.max(4, px - tipW - 14) : px + 14}px`;
      tooltip.style.top = `12px`;
    });
    band.addEventListener("mouseleave", () => {
      crosshair.style.display = "none";
      tooltip.classList.remove("visible");
    });
    svg.appendChild(band);
  });

  stage.insertBefore(svg, tooltip);

  // Summary table: first milestone vs latest milestone
  const first = gc[0];
  const last = gc[gc.length - 1];
  tbody.innerHTML = GC_SERIES.map((s) => {
    const a = first.scenarios?.[s.key];
    const b = last.scenarios?.[s.key];
    const sp = a?.wall_ms && b?.wall_ms ? a.wall_ms / b.wall_ms : null;
    const spCls = sp == null ? "delta-neutral" : sp >= 1.0 ? "delta-good" : "delta-warn";
    return `<tr>
      <td><span class="legend-swatch" style="background:${s.color};margin-right:8px;vertical-align:3px"></span><span class="pkg-name">${escHtml(s.label)}</span></td>
      <td class="num">${a ? fmtNum(a.wall_ms, 1) + " ms" : "—"}</td>
      <td class="num"><strong>${b ? fmtNum(b.wall_ms, 1) + " ms" : "—"}</strong></td>
      <td class="num ${spCls}">${sp ? fmtNum(sp, 2) + "×" : "—"}</td>
      <td class="num">${a?.rss_mb != null ? fmtNum(a.rss_mb, 1) + " MB" : "—"}</td>
      <td class="num">${b?.rss_mb != null ? fmtNum(b.rss_mb, 1) + " MB" : "—"}</td>
      <td class="num">${b?.footprint_mb != null ? fmtNum(b.footprint_mb, 1) + " MB" : "—"}</td>
    </tr>`;
  }).join("");
}

// ---- Optional Library Compile Trend Chart ----
function renderLibTrend() {
  const trend = state.data.library_trend || [];
  const sec = $("#lib-trend-section");
  if (trend.length < 2) {
    sec.style.display = "none";
    return;
  }
  sec.style.display = "block";

  const series = [
    { key: "parsec_check_ms", label: "parsec.sdr (7,185 LOC)", color: "#C93D26" },
    { key: "markdown_check_ms", label: "markdown.sdr (2,333 LOC)", color: "#2A7B6F" },
  ].filter((s) => trend.some((t) => t[s.key] != null));

  $("#lib-trend-legend").innerHTML = series
    .map(
      (s) =>
        `<span class="legend-item" style="cursor:default"><span class="legend-swatch" style="background:${s.color}"></span>${escHtml(s.label)}</span>`
    )
    .join("");

  const stage = $("#lib-trend-stage");
  const tooltip = $("#lib-trend-tooltip");
  stage.querySelectorAll("svg").forEach((n) => n.remove());

  const allVals = series.flatMap((s) => trend.map((t) => t[s.key]).filter((v) => v != null));
  const { min: yMin, max: yMax, ticks: yTicks } = niceTicks(0, Math.max(...allVals) * 1.12, 4);

  const W = 1040;
  const H = 220;
  const pad = { top: 18, right: 24, bottom: 38, left: 66 };
  const plotW = W - pad.left - pad.right;
  const plotH = H - pad.top - pad.bottom;

  const xPos = (i) => pad.left + (i / (trend.length - 1)) * plotW;
  const yPos = (v) => pad.top + plotH - ((v - yMin) / (yMax - yMin || 1)) * plotH;

  const svg = svgEl("svg", { class: "chart-svg", viewBox: `0 0 ${W} ${H}` });
  for (const tv of yTicks) {
    const y = yPos(tv);
    svg.appendChild(svgEl("line", { class: "chart-grid-line", x1: pad.left, x2: W - pad.right, y1: y, y2: y }));
    svg.appendChild(
      svgEl("text", { class: "chart-tick-label", x: pad.left - 10, y: y + 4, "text-anchor": "end" }, `${fmtInt(tv)} ms`)
    );
  }
  svg.appendChild(
    svgEl("line", { class: "chart-axis-line", x1: pad.left, x2: W - pad.right, y1: pad.top + plotH, y2: pad.top + plotH })
  );

  trend.forEach((t, i) => {
    const x = xPos(i);
    const anchor = i === 0 ? "start" : i === trend.length - 1 ? "end" : "middle";
    svg.appendChild(svgEl("text", { class: "chart-tick-label", x, y: pad.top + plotH + 20, "text-anchor": anchor }, t.label || t.short_sha));
  });

  series.forEach((s, sIdx) => {
    const pts = [];
    trend.forEach((t, i) => {
      if (t[s.key] != null) pts.push({ x: xPos(i), y: yPos(t[s.key]), v: t[s.key], i });
    });
    if (pts.length > 1) {
      svg.appendChild(
        svgEl("path", {
          d: pts.map((p, idx) => `${idx === 0 ? "M" : "L"}${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(" "),
          fill: "none",
          stroke: s.color,
          "stroke-width": 2,
        })
      );
    }
    for (const p of pts) {
      svg.appendChild(svgEl("circle", { cx: p.x, cy: p.y, r: 3.5, fill: s.color, stroke: "var(--bg)", "stroke-width": 1.3 }));
      const isFirst = p.i === 0;
      const isLast = p.i === trend.length - 1;
      const anchor = isFirst ? "start" : isLast ? "end" : "middle";
      const dx = isFirst ? 6 : isLast ? -6 : 0;
      const dy = sIdx === 1 ? 15 : -8;
      svg.appendChild(
        svgEl("text", { class: "chart-tick-label", x: p.x + dx, y: p.y + dy, "text-anchor": anchor, fill: s.color }, `${fmtInt(p.v)}ms`)
      );
    }
  });
  stage.insertBefore(svg, tooltip);
}

// ---- Ecosystem Matrix Table ----
function renderEcosystemTable() {
  const rows = (state.data.ecosystem || []).filter(
    (r) => state.ecoFilter === "all" || r.category === state.ecoFilter
  );

  const getSortVal = (r, col) => {
    if (col === "name") return r.name.toLowerCase();
    if (col === "test_or_build_ms") return r.test_ms ?? r.build_ms ?? -1;
    if (col === "peak_rss") return r.test_rss_mb ?? r.build_rss_mb ?? r.check_rss_mb ?? -1;
    return r[col] ?? -1;
  };

  rows.sort((a, b) => {
    const va = getSortVal(a, state.ecoSort);
    const vb = getSortVal(b, state.ecoSort);
    if (typeof va === "string") return state.ecoSortAsc ? va.localeCompare(vb) : vb.localeCompare(va);
    return state.ecoSortAsc ? va - vb : vb - va;
  });

  const maxLps = Math.max(1, ...rows.map((r) => r.check_loc_per_sec || 0));

  $("#eco-body").innerHTML = rows
    .map((r) => {
      const nameHtml = r.repo
        ? `<a href="https://github.com/${escHtml(r.repo)}" target="_blank" rel="noreferrer">${escHtml(r.name)}</a>`
        : escHtml(r.name);
      const catTag = r.category === "app" ? `<span class="cat-tag">app</span>` : "";
      const lpsPct = r.check_loc_per_sec ? Math.min(100, (r.check_loc_per_sec / maxLps) * 100) : 0;
      const tbMs = r.test_ms ?? r.build_ms;
      const tbKind = r.test_ms != null ? "test" : r.build_ms != null ? "build" : "";
      const rss = r.test_rss_mb ?? r.build_rss_mb ?? r.check_rss_mb;

      return `<tr>
        <td>
          <span class="pkg-name">${nameHtml}</span>${catTag}
          <span class="pkg-role">${escHtml(r.role)}</span>
        </td>
        <td class="num">${fmtInt(r.loc)}</td>
        <td class="num">${r.check_ms != null ? fmtNum(r.check_ms, 0) + " ms" : "—"}</td>
        <td class="num">
          <div class="bar-cell">
            <span>${r.check_loc_per_sec != null ? fmtInt(r.check_loc_per_sec) : "—"}</span>
            <div class="bar-track"><div class="bar-fill" style="width:${lpsPct.toFixed(1)}%"></div></div>
          </div>
        </td>
        <td class="num">${tbMs != null ? `${fmtSecFromMs(tbMs)} <span style="color:var(--muted);font-size:11.5px">${tbKind}</span>` : "—"}</td>
        <td class="num">${rss != null ? fmtInt(rss) + " MB" : "—"}</td>
        <td class="num">${r.wasm_kb != null ? fmtNum(r.wasm_kb, 0) + " KB" : "—"}</td>
      </tr>`;
    })
    .join("");
}

// ---- Microbenchmarks Table ----
function renderMicrobenchmarks() {
  const micros = state.data.microbenchmarks || [];
  const sec = $("#micro-section");
  if (micros.length === 0) {
    sec.style.display = "none";
    return;
  }
  sec.style.display = "block";

  const pkgs = ["all", ...new Set(micros.map((m) => m.package))];
  const tabs = $("#micro-pkg-tabs");
  tabs.innerHTML = pkgs
    .map(
      (p) =>
        `<button class="tab-btn${state.microPkg === p ? " active" : ""}" data-mpkg="${escHtml(p)}" type="button">${p === "all" ? "All Packages" : escHtml(p)}</button>`
    )
    .join("");
  tabs.querySelectorAll(".tab-btn").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.microPkg = btn.dataset.mpkg;
      renderMicrobenchmarks();
    });
  });

  const filtered = micros.filter((m) => state.microPkg === "all" || m.package === state.microPkg);
  const maxLogOps = Math.max(1, ...filtered.map((m) => Math.log10(Math.max(1, m.ops_per_sec))));

  $("#micro-body").innerHTML = filtered
    .map((m) => {
      const pct = Math.min(100, (Math.log10(Math.max(1, m.ops_per_sec)) / maxLogOps) * 100);
      return `<tr>
        <td><span class="pkg-name">${escHtml(m.package)}</span></td>
        <td>${escHtml(m.name)}</td>
        <td class="num"><strong>${fmtNs(m.median_ns)}</strong></td>
        <td class="num" style="color:var(--muted)">${fmtNs(m.min_ns)} – ${fmtNs(m.max_ns)}</td>
        <td class="num">
          <div class="bar-cell">
            <span>${fmtInt(m.ops_per_sec)}</span>
            <div class="bar-track"><div class="bar-fill ok" style="width:${pct.toFixed(1)}%"></div></div>
          </div>
        </td>
      </tr>`;
    })
    .join("");
}

// ---- Full Commit Log Table ----
function renderCommitLog() {
  const hist = state.data.compiler_history || [];
  const skipped = state.data.skipped_commits || [];
  $("#commit-log-summary").textContent = `Inspect all ${hist.length} measured commits (${skipped.length} skipped)`;

  $("#commit-body").innerHTML = [...hist]
    .reverse()
    .map((d) => {
      const href = `https://github.com/${d.repo || "sidra-lang/sidra.sdr"}/commit/${d.sha}`;
      return `<tr>
        <td><a class="sha-link" href="${href}" target="_blank" rel="noreferrer">${escHtml(d.short_sha)}</a>${d.tag ? ` <span class="cat-tag">${escHtml(d.tag)}</span>` : ""}</td>
        <td style="white-space:nowrap">${escHtml(fmtDateFull(d.date))}</td>
        <td>${escHtml(d.milestone || d.subject)}</td>
        <td class="num">${fmtInt(d.src_loc)}</td>
        <td class="num">${fmtSecFromMs(d.wall_ms)}</td>
        <td class="num"><strong>${fmtInt(d.loc_per_sec)}</strong></td>
        <td class="num">${d.peak_rss_mb != null ? fmtInt(d.peak_rss_mb) + " MB" : "—"}</td>
        <td class="num">${d.peak_footprint_mb != null ? fmtInt(d.peak_footprint_mb) + " MB" : "—"}</td>
        <td class="num">${d.binary_kb != null ? fmtNum(d.binary_kb / 1024, 2) + " MB" : "—"}</td>
        <td class="num">${d.runtime_a_kb != null ? fmtInt(d.runtime_a_kb) + " KB" : "—"}</td>
        <td class="num">${d.ir_kb != null ? fmtNum(d.ir_kb / 1024, 1) + " MB" : "—"}</td>
      </tr>`;
    })
    .join("");

  const skipEl = $("#skipped-commits-note");
  if (skipped.length > 0) {
    skipEl.innerHTML =
      `Skipped commits (honestly excluded due to build incompatibility on host): ` +
      skipped.map((s) => `<code>${escHtml(s.short_sha)}</code> (${escHtml(s.reason.slice(0, 80))})`).join(", ");
  } else {
    skipEl.textContent = "All curated Era 1–6 milestone commits built and verified cleanly with zero skipped entries.";
  }
}

function renderAllCharts() {
  renderCompilerChart();
  renderGcSection();
  renderLibTrend();
}

// ---- Wire Controls ----
function wireControls() {
  // Compiler metric tabs
  $$("[data-metric]").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.metric = btn.dataset.metric;
      $$("[data-metric]").forEach((b) => {
        b.classList.toggle("active", b === btn);
        b.setAttribute("aria-selected", String(b === btn));
      });
      $("#artifact-sub").style.display = state.metric === "artifacts" ? "inline-flex" : "none";
      renderCompilerChart();
    });
  });

  // Artifact sub-toggle
  $$("[data-art]").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.artifactMetric = btn.dataset.art;
      $$("[data-art]").forEach((b) => b.classList.toggle("active", b === btn));
      renderCompilerChart();
    });
  });

  // GC metric tabs
  $$("[data-gc-metric]").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.gcMetric = btn.dataset.gcMetric;
      $$("[data-gc-metric]").forEach((b) => {
        b.classList.toggle("active", b === btn);
        b.setAttribute("aria-selected", String(b === btn));
      });
      renderGcSection();
    });
  });

  // Ecosystem filter tabs
  $$("[data-eco-filter]").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.ecoFilter = btn.dataset.ecoFilter;
      $$("[data-eco-filter]").forEach((b) => {
        b.classList.toggle("active", b === btn);
        b.setAttribute("aria-selected", String(b === btn));
      });
      renderEcosystemTable();
    });
  });

  // Ecosystem sortable headers
  $$("#eco-table th.sortable").forEach((th) => {
    th.addEventListener("click", () => {
      const col = th.dataset.sort;
      if (state.ecoSort === col) {
        state.ecoSortAsc = !state.ecoSortAsc;
      } else {
        state.ecoSort = col;
        state.ecoSortAsc = col === "name" || col === "check_ms";
      }
      $$("#eco-table th.sortable").forEach((h) => h.classList.toggle("sort-active", h === th));
      renderEcosystemTable();
    });
  });
}

// ---- Boot ----
async function init() {
  wireControls();
  try {
    const resp = await fetch("./data/perf.json", { cache: "no-store" });
    if (!resp.ok) throw new Error(`HTTP ${resp.status}`);
    state.data = await resp.json();
    renderHeaderAndKpis();
    renderEraStrip();
    renderCompareBar();
    renderAllCharts();
    renderEcosystemTable();
    renderMicrobenchmarks();
    renderCommitLog();
  } catch (err) {
    $("#compiler-chart-stage").innerHTML = `<div class="loading-state">Failed to load perf.json: ${escHtml(err.message)}</div>`;
  }
}

init();
