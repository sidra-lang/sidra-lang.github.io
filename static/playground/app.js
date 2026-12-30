// Sidra Pure-Static Homepage & In-Browser Playground
// Zero backend APIs:
// - Prebuilt static ES Module (.mjs) & LLVM 20 IR (.ll) assets for curated examples (including 60fps Canvas2D)
// - Self-hosted Sidra compiler compiled to ES Module (`sidra-compiler.mjs` via `sidra-playground.mjs`)
//   for live client-side `sidra check`, JS execution, and LLVM 20 IR emission of any edit.

import { createSidraPlayground } from "/prebuilt/sidra-playground.mjs?v=4";

const $ = (sel) => document.querySelector(sel);
const $$ = (sel) => [...document.querySelectorAll(sel)];

const editorEl = $("#code-editor");
const highlightEl = $("#editor-highlight");
const gutterEl = $("#editor-gutter");
const exampleTabsEl = $("#example-tabs");
const exampleSummaryEl = $("#example-summary");
const consoleOutputEl = $("#console-output");
const irOutputEl = $("#ir-output");
const runBadgeEl = $("#run-badge");
const cursorPosEl = $("#cursor-pos");
const canvasEl = $("#pg-canvas");
const canvasFpsEl = $("#canvas-fps");
const canvasToggleBtn = $("#canvas-toggle");

const telCompileEl = $("#tel-compile");
const telSizeEl = $("#tel-size");
const telRunEl = $("#tel-run");

const btnRun = $("#btn-run");
const btnCheck = $("#btn-check");
const btnShare = $("#btn-share");
const btnReset = $("#btn-reset");
const themeToggleBtn = $("#theme-toggle");
const themeLabelEl = $("#theme-label");

let examples = [];
let activeExample = null;
let errorLine = null;
let activeTab = "console";

// Prebuilt JS bundle cache
const prebuiltJsCache = new Map();

// In-browser Sidra compiler (lazy singleton)
let playgroundPromise = null;

async function getPlaygroundEngine() {
  if (!playgroundPromise) {
    playgroundPromise = createSidraPlayground("/prebuilt/sidra-compiler.mjs?v=4");
  }
  return playgroundPromise;
}

// Canvas animation state
let canvasRafId = null;
let canvasPaused = false;
let canvasExports = null;
let canvasStartTime = 0;
let canvasPausedAt = 0;
let canvasLastFpsMark = 0;
let canvasFrameCounter = 0;

// Theme toggle (standalone '/' homepage uses Dark/Light label; '/playground/' delegates to boot.mjs)
if (themeToggleBtn && themeLabelEl) {
  function applyTheme(theme) {
    document.documentElement.setAttribute("data-theme", theme);
    themeLabelEl.textContent = theme === "dark" ? "Light" : "Dark";
    try {
      localStorage.setItem("sidra-theme", theme);
    } catch {}
  }
  let saved = "light";
  try {
    const raw = localStorage.getItem("sidra-theme");
    if (raw === "dark" || raw === "light") saved = raw;
  } catch {}
  applyTheme(saved);
  themeToggleBtn.addEventListener("click", () => {
    const cur = document.documentElement.getAttribute("data-theme") || "light";
    applyTheme(cur === "dark" ? "light" : "dark");
  });
}

const copyInstallBtn = $("#btn-copy-install");
if (copyInstallBtn) {
  let copyTimer = null;
  copyInstallBtn.addEventListener("click", async () => {
    const promptText = ($("#install-text")?.textContent || "").replace(/\s+/g, " ").trim();
    try {
      await navigator.clipboard.writeText(promptText);
      copyInstallBtn.textContent = "Copied";
      copyInstallBtn.classList.add("is-copied");
      if (copyTimer) clearTimeout(copyTimer);
      copyTimer = setTimeout(() => {
        copyInstallBtn.textContent = "Copy";
        copyInstallBtn.classList.remove("is-copied");
      }, 1400);
    } catch {}
  });
}

// ---- In-Browser Sidra Compiler Loader ----
async function getBrowserCompiler() {
  const pg = await getPlaygroundEngine();
  return {
    check(source) {
      const t0 = performance.now();
      const res = pg.check(source);
      const durationMs = Math.max(0.1, Number((performance.now() - t0).toFixed(1)));
      return {
        ok: res.ok,
        error: res.error ? res.error.replaceAll("<input>", "playground.sdr") : null,
        durationMs,
      };
    },
    emitIr(source) {
      const res = pg.emitIr(source);
      return {
        ...res,
        error: res.error ? res.error.replaceAll("<input>", "playground.sdr") : null,
      };
    },
  };
}

// ---- Sidra Syntax Highlighter ----
const KEYWORDS = new Set([
  "pub", "opaque", "verified", "auto", "def", "data", "type", "concept", "instance",
  "effect", "use", "as", "let", "in", "if", "else", "match",
  "while", "for", "break", "continue", "defer", "boundary", "exit", "cell",
  "extern", "requires", "ensures", "invariant", "decreases", "modifies",
  "forall", "exists", "assert", "assume", "old", "true", "false",
]);

function escapeHtml(s) {
  return s.replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
}

function highlightLine(line) {
  let out = "";
  let i = 0;
  const n = line.length;
  while (i < n) {
    if (line[i] === "/" && line[i + 1] === "/") {
      out += `<span class="tok-cmt">${escapeHtml(line.slice(i))}</span>`;
      break;
    }
    if (line[i] === '"') {
      let j = i + 1;
      while (j < n && line[j] !== '"') {
        if (line[j] === "\\") j++;
        j++;
      }
      if (j < n) j++;
      out += `<span class="tok-str">${escapeHtml(line.slice(i, j))}</span>`;
      i = j;
      continue;
    }
    if (/[0-9]/.test(line[i]) && (i === 0 || !/[A-Za-z0-9_]/.test(line[i - 1]))) {
      let j = i + 1;
      while (j < n && /[0-9a-fA-FxXoObB_.]/.test(line[j])) j++;
      out += `<span class="tok-num">${escapeHtml(line.slice(i, j))}</span>`;
      i = j;
      continue;
    }
    if (/[A-Za-z_]/.test(line[i])) {
      let j = i + 1;
      while (j < n && /[A-Za-z0-9_]/.test(line[j])) j++;
      const word = line.slice(i, j);
      if (KEYWORDS.has(word)) out += `<span class="tok-kw">${word}</span>`;
      else if (/^[A-Z]/.test(word)) out += `<span class="tok-ty">${word}</span>`;
      else if (line[j] === "(") out += `<span class="tok-fn">${word}</span>`;
      else out += word;
      i = j;
      continue;
    }
    if (line.startsWith("<==>", i)) {
      out += `<span class="tok-op">&lt;==&gt;</span>`;
      i += 4;
      continue;
    }
    if (line.startsWith("==>", i)) {
      out += `<span class="tok-op">==&gt;</span>`;
      i += 3;
      continue;
    }
    if ((line[i] === "-" && line[i + 1] === ">") || (line[i] === "<" && line[i + 1] === "-") || (line[i] === "=" && line[i + 1] === ">") || (line[i] === "?" && line[i + 1] === "?")) {
      out += `<span class="tok-op">${escapeHtml(line.slice(i, i + 2))}</span>`;
      i += 2;
      continue;
    }
    out += escapeHtml(line[i]);
    i++;
  }
  return out;
}

function renderEditorHighlight() {
  const lines = editorEl.value.split("\n");
  const gutterLines = [];
  const htmlLines = [];
  for (let idx = 0; idx < lines.length; idx++) {
    const ln = idx + 1;
    gutterLines.push(String(ln));
    const highlighted = highlightLine(lines[idx]) || " ";
    if (errorLine === ln) {
      htmlLines.push(`<span class="err-line-hl">${highlighted}</span>`);
    } else {
      htmlLines.push(highlighted);
    }
  }
  gutterEl.textContent = gutterLines.join("\n");
  highlightEl.innerHTML = htmlLines.join("\n") + "\n";
  syncEditorScroll();
}

function syncEditorScroll() {
  highlightEl.scrollTop = editorEl.scrollTop;
  highlightEl.scrollLeft = editorEl.scrollLeft;
  gutterEl.scrollTop = editorEl.scrollTop;
}

function updateCursorPos() {
  const pos = editorEl.selectionStart || 0;
  const before = editorEl.value.slice(0, pos);
  const lines = before.split("\n");
  cursorPosEl.textContent = `Ln ${lines.length}, Col ${lines[lines.length - 1].length + 1}`;
}

editorEl.addEventListener("input", () => {
  errorLine = null;
  renderEditorHighlight();
  updateCursorPos();
});
editorEl.addEventListener("scroll", syncEditorScroll);
editorEl.addEventListener("click", updateCursorPos);
editorEl.addEventListener("keyup", updateCursorPos);
editorEl.addEventListener("keydown", (e) => {
  if ((e.metaKey || e.ctrlKey) && e.key === "Enter") {
    e.preventDefault();
    if (e.shiftKey) runCheck();
    else runCurrentCode();
    return;
  }
  if (e.key === "Tab") {
    e.preventDefault();
    const start = editorEl.selectionStart;
    const end = editorEl.selectionEnd;
    editorEl.value = editorEl.value.slice(0, start) + "    " + editorEl.value.slice(end);
    editorEl.selectionStart = editorEl.selectionEnd = start + 4;
    renderEditorHighlight();
    updateCursorPos();
  }
});

// ---- Tabs & Status ----
function setStatus(kind, text) {
  runBadgeEl.className = `status-text status-${kind}`;
  runBadgeEl.textContent = text;
}

function setOutputTab(tab) {
  activeTab = tab;
  $$(".out-tab").forEach((btn) => {
    const isAct = btn.dataset.tab === tab;
    btn.classList.toggle("active", isAct);
    btn.setAttribute("aria-selected", String(isAct));
  });
  $("#panel-console").classList.toggle("active", tab === "console");
  $("#panel-canvas").classList.toggle("active", tab === "canvas");
  $("#panel-ir").classList.toggle("active", tab === "ir");

  if (tab === "ir") {
    emitLlvmIrInBrowser();
  }
}

$$(".out-tab").forEach((btn) => {
  btn.addEventListener("click", () => setOutputTab(btn.dataset.tab));
});

function parseErrorLine(errText) {
  if (!errText) return null;
  const m = errText.match(/(?:playground\.sdr|<input>):(\d+):/);
  return m ? Number(m[1]) : null;
}

function formatBytes(n) {
  if (!Number.isFinite(n)) return "—";
  if (n < 1024) return `${n} B`;
  return `${(n / 1024).toFixed(1)} KB`;
}

// ---- Canvas 60fps Runner ----
function stopCanvasLoop() {
  if (canvasRafId !== null) {
    cancelAnimationFrame(canvasRafId);
    canvasRafId = null;
  }
  canvasExports = null;
  canvasPaused = false;
  canvasToggleBtn.textContent = "Pause";
}

function syncCanvasResolution() {
  const rect = canvasEl.getBoundingClientRect();
  const dpr = Math.min(2, window.devicePixelRatio || 1);
  const w = Math.max(260, Math.round((rect.width || 480) * dpr));
  const h = Math.max(240, Math.round((rect.height || 380) * dpr));
  if (canvasEl.width !== w || canvasEl.height !== h) {
    canvasEl.width = w;
    canvasEl.height = h;
  }
  return { cssW: rect.width || 480, cssH: rect.height || 380, dpr };
}

async function startCanvasJs(jsUrl) {
  stopCanvasLoop();
  setOutputTab("canvas");

  const ctx = canvasEl.getContext("2d", { alpha: false });
  const logs = [];
  const prevPrint = globalThis.__sidra_print;
  globalThis.__sidra_print = (line) => logs.push(String(line));

  globalThis.sdr_canvas_clear = (r, g, b) => {
    const { cssW, cssH } = syncCanvasResolution();
    ctx.fillStyle = `rgb(${Number(r)},${Number(g)},${Number(b)})`;
    ctx.fillRect(0, 0, cssW, cssH);
  };
  globalThis.sdr_canvas_circle = (x, y, radius, r, g, b, a) => {
    ctx.beginPath();
    ctx.arc(x, y, Math.max(0.5, radius), 0, Math.PI * 2);
    ctx.fillStyle = `rgba(${Number(r)},${Number(g)},${Number(b)},${a})`;
    ctx.fill();
  };
  globalThis.sdr_canvas_ring = (x, y, radius, width, r, g, b, a) => {
    ctx.beginPath();
    ctx.arc(x, y, Math.max(0.5, radius), 0, Math.PI * 2);
    ctx.strokeStyle = `rgba(${Number(r)},${Number(g)},${Number(b)},${a})`;
    ctx.lineWidth = Math.max(0.5, width);
    ctx.stroke();
  };
  globalThis.sdr_canvas_line = (x1, y1, x2, y2, width, r, g, b, a) => {
    ctx.beginPath();
    ctx.moveTo(x1, y1);
    ctx.lineTo(x2, y2);
    ctx.strokeStyle = `rgba(${Number(r)},${Number(g)},${Number(b)},${a})`;
    ctx.lineWidth = Math.max(0.5, width);
    ctx.stroke();
  };

  const t0 = performance.now();
  const mod = await import(`${jsUrl}?v=4`);
  if (prevPrint === undefined) delete globalThis.__sidra_print;
  else globalThis.__sidra_print = prevPrint;

  canvasExports = mod;
  const initMs = Math.max(0.1, Number((performance.now() - t0).toFixed(2)));
  consoleOutputEl.className = "console-pre";
  consoleOutputEl.textContent = logs.length ? logs.join("\n") : "Canvas module running.";
  telRunEl.textContent = `${initMs} ms`;

  canvasStartTime = performance.now();
  canvasLastFpsMark = canvasStartTime;
  canvasFrameCounter = 0;

  function tick(now) {
    if (!canvasExports) return;
    canvasRafId = requestAnimationFrame(tick);
    if (canvasPaused) return;
    const { cssW, cssH, dpr } = syncCanvasResolution();
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    const tSec = (now - canvasStartTime) / 1000;
    try {
      canvasExports.sdr_frame(tSec, cssW, cssH);
    } catch (err) {
      stopCanvasLoop();
      setStatus("err", "Runtime error");
      setOutputTab("console");
      consoleOutputEl.className = "console-pre is-error";
      consoleOutputEl.textContent = `Canvas runtime error: ${err.message || err}`;
      return;
    }
    canvasFrameCounter++;
    if (now - canvasLastFpsMark >= 500) {
      const fps = Math.round((canvasFrameCounter * 1000) / (now - canvasLastFpsMark));
      canvasFpsEl.textContent = `${fps} fps · Canvas2D`;
      canvasFrameCounter = 0;
      canvasLastFpsMark = now;
    }
  }
  canvasRafId = requestAnimationFrame(tick);
}

canvasToggleBtn.addEventListener("click", () => {
  if (!canvasExports) return;
  canvasPaused = !canvasPaused;
  if (canvasPaused) {
    canvasPausedAt = performance.now();
    canvasToggleBtn.textContent = "Resume";
  } else {
    canvasStartTime += performance.now() - canvasPausedAt;
    canvasToggleBtn.textContent = "Pause";
  }
});

async function fetchPrebuiltJs(ex) {
  if (prebuiltJsCache.has(ex.jsUrl)) return prebuiltJsCache.get(ex.jsUrl);
  const resp = await fetch(`${ex.jsUrl}?v=4`);
  if (!resp.ok) throw new Error(`Failed to fetch ${ex.jsUrl}`);
  const text = await resp.text();
  prebuiltJsCache.set(ex.jsUrl, text);
  return text;
}

function stripEsmExports(jsCode) {
  return jsCode
    .replace(/^\s*export\s*\{[^}]*\}\s*;?\s*$/gm, "")
    .replace(/^\s*export\s+default\s+/gm, "")
    .replace(/^\s*export\s+(?=(?:async\s+)?(?:function|const|let|var|class)\b)/gm, "");
}

// ---- Actions (100% Pure Client-Side) ----
async function runCheck() {
  const code = editorEl.value;
  setStatus("busy", "Checking in browser…");
  btnCheck.disabled = true;
  try {
    const pg = await getPlaygroundEngine();
    const t0 = performance.now();
    const res = pg.check(code);
    const durationMs = Math.max(0.1, Number((performance.now() - t0).toFixed(1)));
    if (res.ok) {
      errorLine = null;
      renderEditorHighlight();
      setStatus("ok", `Checked · ${durationMs} ms`);
      setOutputTab("console");
      consoleOutputEl.className = "console-pre is-ok-note";
      consoleOutputEl.textContent =
        `✓ sidra check passed in-browser (${durationMs} ms)\n` +
        `  Zero type, exhaustiveness, local, Send, effect, or contract errors (self-hosted JS compiler).`;
      telCompileEl.textContent = `${durationMs} ms (browser)`;
    } else {
      const errText = (res.error || "Check failed").replaceAll("<input>", "playground.sdr");
      errorLine = parseErrorLine(errText);
      renderEditorHighlight();
      setStatus("err", "Check error");
      setOutputTab("console");
      consoleOutputEl.className = "console-pre is-error";
      consoleOutputEl.textContent = errText;
      telCompileEl.textContent = `${durationMs} ms (browser)`;
    }
  } catch (err) {
    setStatus("err", "Compiler load error");
    consoleOutputEl.className = "console-pre is-error";
    consoleOutputEl.textContent = String(err);
  } finally {
    btnCheck.disabled = false;
  }
}

async function runCurrentCode() {
  const code = editorEl.value;
  stopCanvasLoop();
  btnRun.disabled = true;

  try {
    // 1. Exact match with a prebuilt static example -> run instantaneously
    const matched = examples.find((ex) => ex.code.trim() === code.trim());
    if (matched) {
      setStatus("busy", "Loading prebuilt example…");
      const tFetch = performance.now();
      const jsText = await fetchPrebuiltJs(matched);
      const fetchMs = Math.max(0.1, Number((performance.now() - tFetch).toFixed(1)));
      errorLine = null;
      renderEditorHighlight();
      telCompileEl.textContent = `static (${fetchMs} ms)`;
      telSizeEl.textContent = formatBytes(jsText.length);

      if (matched.hasCanvas) {
        await startCanvasJs(matched.jsUrl);
        setStatus("ok", "Running 60fps");
      } else {
        setStatus("busy", "Running…");
        const tRun = performance.now();
        const stdout = [];
        const prevPrint = globalThis.__sidra_print;
        globalThis.__sidra_print = (line) => stdout.push(String(line));
        let runErr = null;
        try {
          const runnable = stripEsmExports(jsText);
          new Function(runnable)();
        } catch (err) {
          runErr = err && err.message ? err.message : String(err);
        } finally {
          if (prevPrint === undefined) delete globalThis.__sidra_print;
          else globalThis.__sidra_print = prevPrint;
        }
        const runMs = Math.max(0.1, Number((performance.now() - tRun).toFixed(2)));
        setOutputTab("console");
        telRunEl.textContent = `${runMs} ms`;
        if (!runErr) {
          setStatus("ok", "Exited 0");
          consoleOutputEl.className = "console-pre";
          consoleOutputEl.textContent = stdout.length
            ? stdout.join("\n")
            : "(Program exited cleanly with no stdout output.)";
        } else {
          setStatus("err", "Runtime error");
          consoleOutputEl.className = "console-pre is-error";
          consoleOutputEl.textContent = `Runtime error: ${runErr}`;
        }
      }
      if (activeTab === "ir") {
        const irResp = await fetch(`${matched.irUrl}?v=4`);
        if (irResp.ok) {
          const ir = await irResp.text();
          irOutputEl.textContent = `; LLVM 20 IR (${ir.split("\n").length} lines · prebuilt)\n\n${ir}`;
        }
      }
      return;
    }

    // 2. Arbitrary edited code -> compile & execute 100% client-side via self-hosted JS compiler
    setStatus("busy", "Compiling in browser…");
    const pg = await getPlaygroundEngine();
    const t0 = performance.now();
    const res = await pg.runJs(code);
    const totalMs = Math.max(0.1, Number((performance.now() - t0).toFixed(1)));
    setOutputTab("console");

    if (res.ok) {
      errorLine = null;
      renderEditorHighlight();
      setStatus("ok", "Exited 0");
      consoleOutputEl.className = "console-pre";
      consoleOutputEl.textContent =
        res.stdout && res.stdout.length
          ? res.stdout.join("\n")
          : "(Program exited cleanly with no stdout output.)";
      telCompileEl.textContent = `${totalMs} ms (browser)`;
      telSizeEl.textContent = res.js ? formatBytes(res.js.length) + " JS" : "—";
      telRunEl.textContent = "in-browser";
    } else {
      const errText = (res.error || "Compilation failed").replaceAll("<input>", "playground.sdr");
      errorLine = parseErrorLine(errText);
      renderEditorHighlight();
      setStatus("err", "Error");
      consoleOutputEl.className = "console-pre is-error";
      const prefix = res.stdout && res.stdout.length ? res.stdout.join("\n") + "\n\n" : "";
      consoleOutputEl.textContent = `${prefix}${errText}`;
      telCompileEl.textContent = `${totalMs} ms (browser)`;
      telSizeEl.textContent = "—";
      telRunEl.textContent = "—";
    }
    if (activeTab === "ir") emitLlvmIrInBrowser();
  } catch (err) {
    setStatus("err", "Error");
    setOutputTab("console");
    consoleOutputEl.className = "console-pre is-error";
    consoleOutputEl.textContent = String(err);
  } finally {
    btnRun.disabled = false;
  }
}

async function emitLlvmIrInBrowser() {
  const code = editorEl.value;
  const matched = examples.find((ex) => ex.code.trim() === code.trim());
  if (matched) {
    irOutputEl.textContent = "; Loading prebuilt LLVM 20 IR…";
    try {
      const irResp = await fetch(`${matched.irUrl}?v=4`);
      if (irResp.ok) {
        const ir = await irResp.text();
        irOutputEl.textContent = `; LLVM 20 IR (${ir.split("\n").length} lines · prebuilt)\n\n${ir}`;
        return;
      }
    } catch {}
  }

  irOutputEl.textContent = "; Emitting LLVM 20 IR in-browser (self-hosted JS compiler)…";
  try {
    const compiler = await getBrowserCompiler();
    const res = compiler.emitIr(code);
    if (res.ok) {
      irOutputEl.textContent = `; LLVM 20 IR (${res.irLines} lines · ${res.durationMs} ms · in-browser)\n\n${res.ir}`;
    } else {
      irOutputEl.textContent = `; IR emission error:\n${res.error}`;
    }
  } catch (err) {
    irOutputEl.textContent = `; Failed to run in-browser compiler: ${err}`;
  }
}

// ---- Examples & Shareable URL ----
function selectExample(ex, autoRun = false) {
  activeExample = ex;
  stopCanvasLoop();
  errorLine = null;
  editorEl.value = ex.code;
  exampleSummaryEl.textContent = ex.summary;
  renderEditorHighlight();
  updateCursorPos();

  $$(".ex-pill").forEach((el) => {
    const isAct = el.dataset.id === ex.id;
    el.classList.toggle("active", isAct);
    el.setAttribute("aria-selected", String(isAct));
  });

  if (autoRun) runCurrentCode();
}

function encodeCodeHash(code) {
  const bytes = new TextEncoder().encode(code);
  let bin = "";
  for (const b of bytes) bin += String.fromCharCode(b);
  return "#code=" + encodeURIComponent(btoa(bin));
}

function decodeCodeHash() {
  const h = window.location.hash || "";
  if (!h.startsWith("#code=")) return null;
  try {
    const b64 = decodeURIComponent(h.slice(6));
    const bin = atob(b64);
    const bytes = new Uint8Array(bin.length);
    for (let i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
    return new TextDecoder().decode(bytes);
  } catch {
    return null;
  }
}

btnRun.addEventListener("click", runCurrentCode);
btnCheck.addEventListener("click", runCheck);
btnReset.addEventListener("click", () => {
  if (activeExample) selectExample(activeExample, true);
});
btnShare.addEventListener("click", async () => {
  const url = `${window.location.origin}${window.location.pathname}${encodeCodeHash(editorEl.value)}`;
  try {
    await navigator.clipboard.writeText(url);
    const prev = btnShare.textContent;
    btnShare.textContent = "Copied";
    setTimeout(() => (btnShare.textContent = prev), 1400);
  } catch {
    window.location.hash = encodeCodeHash(editorEl.value);
  }
});

async function init() {
  const res = await fetch("/prebuilt/examples.json?v=4");
  const data = await res.json();
  examples = data.examples || [];

  exampleTabsEl.innerHTML = "";
  for (const ex of examples) {
    const btn = document.createElement("button");
    btn.type = "button";
    btn.className = "ex-pill";
    btn.dataset.id = ex.id;
    btn.setAttribute("role", "tab");
    btn.textContent = ex.title;
    btn.addEventListener("click", () => selectExample(ex, true));
    exampleTabsEl.appendChild(btn);
  }

  const shared = decodeCodeHash();
  const hashId = (window.location.hash || "").replace(/^#/, "");
  const linked = hashId ? examples.find((e) => e.id === hashId) : null;
  if (shared) {
    activeExample = examples[0] || null;
    editorEl.value = shared;
    exampleSummaryEl.textContent = "Loaded from shared URL";
    renderEditorHighlight();
    updateCursorPos();
    runCurrentCode();
  } else if (linked) {
    selectExample(linked, true);
  } else if (examples.length > 0) {
    selectExample(examples[0], true);
  }
}

init().catch((err) => {
  setStatus("err", "Init failed");
  consoleOutputEl.className = "console-pre is-error";
  consoleOutputEl.textContent = `Failed to initialize static playground: ${err}`;
});
