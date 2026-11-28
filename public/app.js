// Geisha Pure-Static Homepage & In-Browser Playground
// Zero backend APIs:
// - Prebuilt static .wasm & .ll assets for curated examples (including 60fps Canvas2D)
// - PR #15 `geisha-playground.wasm` (`createGeishaPlayground`) for live client-side check & JS execution of ANY edit
// - In-browser `geisha_compiler.wasm` for live LLVM 20 wasm32 IR emission

import { createGeishaPlayground } from "/prebuilt/geisha-playground.mjs";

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
const telHeapEl = $("#tel-heap");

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
let activeWorker = null;
let workerTimer = null;

// Prebuilt wasm byte cache
const prebuiltWasmCache = new Map();

// In-browser Geisha compilers (lazy singletons)
let compilerPromise = null;
let playgroundPromise = null;

async function getPlaygroundEngine() {
  if (!playgroundPromise) {
    playgroundPromise = createGeishaPlayground("/prebuilt/geisha-playground.wasm");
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

// ---- Theme (Light-first) ----
function applyTheme(theme) {
  document.documentElement.setAttribute("data-theme", theme);
  themeLabelEl.textContent = theme === "dark" ? "Light" : "Dark";
  try {
    localStorage.setItem("geisha-theme", theme);
  } catch {}
}

(() => {
  let saved = "light";
  try {
    saved = localStorage.getItem("geisha-theme") || "light";
  } catch {}
  applyTheme(saved);
})();

themeToggleBtn.addEventListener("click", () => {
  const cur = document.documentElement.getAttribute("data-theme") || "light";
  applyTheme(cur === "dark" ? "light" : "dark");
});

const copyInstallBtn = $("#btn-copy-install");
if (copyInstallBtn) {
  copyInstallBtn.addEventListener("click", async () => {
    const cmd = $("#install-text")?.textContent || "";
    try {
      await navigator.clipboard.writeText(cmd);
      copyInstallBtn.textContent = "Copied";
      setTimeout(() => (copyInstallBtn.textContent = "Copy"), 1400);
    } catch {}
  });
}

// ---- In-Browser Geisha Compiler Wasm Loader ----
async function getBrowserCompiler() {
  if (compilerPromise) return compilerPromise;
  compilerPromise = (async () => {
    const resp = await fetch("/prebuilt/geisha_compiler.wasm");
    if (!resp.ok) throw new Error(`Failed to fetch geisha_compiler.wasm (${resp.status})`);
    const bytes = new Uint8Array(await resp.arrayBuffer());
    const mod = await WebAssembly.compile(bytes);
    const env = {};
    for (const imp of WebAssembly.Module.imports(mod)) {
      env[imp.name] = () => 0;
    }
    const inst = await WebAssembly.instantiate(mod, { env });
    const ex = inst.exports;
    ex.__geisha_init();

    const enc = new TextEncoder();
    const dec = new TextDecoder("utf-8");

    function writeStr(str) {
      const raw = enc.encode(str);
      const ptr = ex.gs_wasm_alloc(raw.length + 1) >>> 0;
      const view = new Uint8Array(ex.memory.buffer, ptr, raw.length + 1);
      view.set(raw);
      view[raw.length] = 0;
      return ptr;
    }

    function readStr(ptr) {
      const p = ptr >>> 0;
      if (!p) return "";
      const len = ex.gs_wasm_str_len(p) >>> 0;
      return dec.decode(new Uint8Array(ex.memory.buffer, p, len));
    }

    function maybeGc() {
      if (typeof ex.gs_wasm_gc_collect === "function") {
        ex.gs_wasm_gc_collect();
      }
    }

    return {
      check(source) {
        const t0 = performance.now();
        const raw = readStr(ex.gs_check_source(writeStr(source)));
        const durationMs = Math.max(0.1, Number((performance.now() - t0).toFixed(1)));
        maybeGc();
        if (raw === "OK") return { ok: true, error: null, durationMs };
        return {
          ok: false,
          error: raw.startsWith("ERR:") ? raw.slice(4).replaceAll("<input>", "playground.gsa") : raw,
          durationMs,
        };
      },
      emitIr(source) {
        const t0 = performance.now();
        const raw = readStr(ex.gs_emit_ir(writeStr(source)));
        const durationMs = Math.max(0.1, Number((performance.now() - t0).toFixed(1)));
        maybeGc();
        if (raw.startsWith("OK:")) {
          const ir = raw.slice(3);
          return { ok: true, ir, irLines: ir.split("\n").length, durationMs };
        }
        return {
          ok: false,
          error: raw.startsWith("ERR:") ? raw.slice(4).replaceAll("<input>", "playground.gsa") : raw,
          durationMs,
        };
      },
    };
  })();
  return compilerPromise;
}

// ---- Geisha Syntax Highlighter ----
const KEYWORDS = new Set([
  "pub", "def", "data", "type", "concept", "instance", "use", "open", "as",
  "let", "in", "if", "else", "match", "while", "extern", "true", "false",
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
    if (line[i] === "-" && line[i + 1] === ">") {
      out += `<span class="tok-op">-&gt;</span>`;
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
  const m = errText.match(/(?:playground\.gsa|<input>):(\d+):/);
  return m ? Number(m[1]) : null;
}

function formatBytes(n) {
  if (!Number.isFinite(n)) return "—";
  if (n < 1024) return `${n} B`;
  return `${(n / 1024).toFixed(1)} KB`;
}

// ---- Canvas 60fps Wasm Runner ----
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

async function startCanvasWasm(wasmBytes) {
  stopCanvasLoop();
  setOutputTab("canvas");

  const ctx = canvasEl.getContext("2d", { alpha: false });
  const dec = new TextDecoder("utf-8");
  const logs = [];
  let memory = null;

  const t0 = performance.now();
  const mod = await WebAssembly.compile(wasmBytes);
  const inst = await WebAssembly.instantiate(mod, {
    env: {
      sin: Math.sin, cos: Math.cos, tan: Math.tan, atan2: Math.atan2,
      exp: Math.exp, log: Math.log, sqrt: Math.sqrt, pow: Math.pow,
      tanh: Math.tanh, floor: Math.floor, ceil: Math.ceil, fabs: Math.abs,
      fma: (a, b, c) => a * b + c,
      sinf: Math.sin, cosf: Math.cos, expf: Math.exp, logf: Math.log,
      sqrtf: Math.sqrt, powf: Math.pow,
      gs_log(ptr, len) {
        if (!memory) return;
        logs.push(dec.decode(new Uint8Array(memory.buffer, ptr >>> 0, len >>> 0)));
      },
      gs_canvas_clear(r, g, b) {
        const { cssW, cssH } = syncCanvasResolution();
        ctx.fillStyle = `rgb(${r},${g},${b})`;
        ctx.fillRect(0, 0, cssW, cssH);
      },
      gs_canvas_circle(x, y, radius, r, g, b, a) {
        ctx.beginPath();
        ctx.arc(x, y, Math.max(0.5, radius), 0, Math.PI * 2);
        ctx.fillStyle = `rgba(${r},${g},${b},${a})`;
        ctx.fill();
      },
      gs_canvas_ring(x, y, radius, width, r, g, b, a) {
        ctx.beginPath();
        ctx.arc(x, y, Math.max(0.5, radius), 0, Math.PI * 2);
        ctx.strokeStyle = `rgba(${r},${g},${b},${a})`;
        ctx.lineWidth = Math.max(0.5, width);
        ctx.stroke();
      },
      gs_canvas_line(x1, y1, x2, y2, width, r, g, b, a) {
        ctx.beginPath();
        ctx.moveTo(x1, y1);
        ctx.lineTo(x2, y2);
        ctx.strokeStyle = `rgba(${r},${g},${b},${a})`;
        ctx.lineWidth = Math.max(0.5, width);
        ctx.stroke();
      },
    },
  });

  memory = inst.exports.memory;
  canvasExports = inst.exports;
  if (typeof inst.exports.__geisha_init === "function") inst.exports.__geisha_init();

  const initMs = Math.max(0.1, Number((performance.now() - t0).toFixed(2)));
  consoleOutputEl.className = "console-pre";
  consoleOutputEl.textContent = logs.length ? logs.join("\n") : "Canvas Wasm module running.";
  telRunEl.textContent = `${initMs} ms`;
  if (typeof inst.exports.gs_wasm_heap_live === "function") {
    telHeapEl.textContent = formatBytes(inst.exports.gs_wasm_heap_live() >>> 0);
  }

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
      canvasExports.gs_frame(tSec, cssW, cssH);
      if (typeof canvasExports.gs_wasm_gc_collect === "function" && canvasFrameCounter % 120 === 0) {
        canvasExports.gs_wasm_gc_collect();
      }
    } catch (err) {
      stopCanvasLoop();
      setStatus("err", "Wasm trap");
      setOutputTab("console");
      consoleOutputEl.className = "console-pre is-error";
      consoleOutputEl.textContent = `Canvas runtime trap: ${err.message || err}`;
      return;
    }
    canvasFrameCounter++;
    if (now - canvasLastFpsMark >= 500) {
      const fps = Math.round((canvasFrameCounter * 1000) / (now - canvasLastFpsMark));
      canvasFpsEl.textContent = `${fps} fps · wasm32`;
      canvasFrameCounter = 0;
      canvasLastFpsMark = now;
      if (typeof canvasExports.gs_wasm_heap_live === "function") {
        telHeapEl.textContent = formatBytes(canvasExports.gs_wasm_heap_live() >>> 0);
      }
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

// ---- Web Worker Sandbox Execution ----
function terminateWorker() {
  if (activeWorker) {
    activeWorker.terminate();
    activeWorker = null;
  }
  if (workerTimer) {
    clearTimeout(workerTimer);
    workerTimer = null;
  }
}

function executeInWasmWorker(wasmBytes) {
  return new Promise((resolve) => {
    terminateWorker();
    const worker = new Worker("/wasm-worker.js");
    activeWorker = worker;

    workerTimer = setTimeout(() => {
      terminateWorker();
      resolve({
        ok: false,
        logs: [],
        runMs: 5000,
        error: "Execution timed out after 5.0s (terminated safely in Web Worker sandbox).",
      });
    }, 5000);

    worker.onmessage = (ev) => {
      terminateWorker();
      resolve(ev.data);
    };
    worker.onerror = (ev) => {
      terminateWorker();
      resolve({ ok: false, logs: [], runMs: 0, error: ev.message || "Worker error" });
    };
    worker.postMessage({ bytes: wasmBytes });
  });
}

async function fetchPrebuiltWasm(ex) {
  if (prebuiltWasmCache.has(ex.wasmUrl)) return prebuiltWasmCache.get(ex.wasmUrl);
  const resp = await fetch(ex.wasmUrl);
  if (!resp.ok) throw new Error(`Failed to fetch ${ex.wasmUrl}`);
  const bytes = new Uint8Array(await resp.arrayBuffer());
  prebuiltWasmCache.set(ex.wasmUrl, bytes);
  return bytes;
}

// ---- Actions (100% Pure Client-Side) ----
async function runCheck() {
  const code = editorEl.value;
  setStatus("busy", "Checking in Wasm…");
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
        `✓ geisha check passed in-browser (${durationMs} ms)\n` +
        `  Zero type, exhaustiveness, $Scoped, or Send errors (geisha-playground.wasm).`;
      telCompileEl.textContent = `${durationMs} ms (wasm)`;
    } else {
      const errText = (res.error || "Check failed").replaceAll("<input>", "playground.gsa");
      errorLine = parseErrorLine(errText);
      renderEditorHighlight();
      setStatus("err", "Check error");
      setOutputTab("console");
      consoleOutputEl.className = "console-pre is-error";
      consoleOutputEl.textContent = errText;
      telCompileEl.textContent = `${durationMs} ms (wasm)`;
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
    // 1. Exact match with a prebuilt static .wasm example -> run native Wasm32 sandbox / 60fps Canvas
    const matched = examples.find((ex) => ex.code.trim() === code.trim());
    if (matched) {
      setStatus("busy", "Loading static .wasm…");
      const tFetch = performance.now();
      const wasmBytes = await fetchPrebuiltWasm(matched);
      const fetchMs = Math.max(0.1, Number((performance.now() - tFetch).toFixed(1)));
      errorLine = null;
      renderEditorHighlight();
      telCompileEl.textContent = `static (${fetchMs} ms)`;
      telSizeEl.textContent = formatBytes(wasmBytes.length);

      if (matched.hasCanvas) {
        await startCanvasWasm(wasmBytes);
        setStatus("ok", "Running 60fps");
      } else {
        setStatus("busy", "Running Wasm…");
        const exec = await executeInWasmWorker(wasmBytes);
        setOutputTab("console");
        telRunEl.textContent = `${exec.runMs} ms`;
        telHeapEl.textContent = exec.ok ? formatBytes(exec.heapLive) : "—";
        if (exec.ok) {
          setStatus("ok", "Exited 0");
          consoleOutputEl.className = "console-pre";
          consoleOutputEl.textContent = exec.logs.length
            ? exec.logs.join("\n")
            : "(Program exited cleanly with no stdout output.)";
        } else {
          setStatus("err", "Runtime trap");
          consoleOutputEl.className = "console-pre is-error";
          consoleOutputEl.textContent = `Runtime error: ${exec.error}`;
        }
      }
      if (activeTab === "ir") emitLlvmIrInBrowser();
      return;
    }

    // 2. Arbitrary edited code -> compile & execute 100% client-side via PR #15 geisha-playground.wasm!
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
      telHeapEl.textContent = "—";
    } else {
      const errText = (res.error || "Compilation failed").replaceAll("<input>", "playground.gsa");
      errorLine = parseErrorLine(errText);
      renderEditorHighlight();
      setStatus("err", "Error");
      consoleOutputEl.className = "console-pre is-error";
      const prefix = res.stdout && res.stdout.length ? res.stdout.join("\n") + "\n\n" : "";
      consoleOutputEl.textContent = `${prefix}${errText}`;
      telCompileEl.textContent = `${totalMs} ms (browser)`;
      telSizeEl.textContent = "—";
      telRunEl.textContent = "—";
      telHeapEl.textContent = "—";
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
  irOutputEl.textContent = "; Emitting LLVM 20 wasm32 IR in-browser (geisha_compiler.wasm)…";
  try {
    const compiler = await getBrowserCompiler();
    const res = compiler.emitIr(code);
    if (res.ok) {
      irOutputEl.textContent = `; LLVM 20 wasm32 IR (${res.irLines} lines · ${res.durationMs} ms · in-browser Wasm)\n\n${res.ir}`;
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
  const res = await fetch("/prebuilt/examples.json");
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
  if (shared) {
    activeExample = examples[0] || null;
    editorEl.value = shared;
    exampleSummaryEl.textContent = "Loaded from shared URL";
    renderEditorHighlight();
    updateCursorPos();
    runCurrentCode();
  } else if (examples.length > 0) {
    selectExample(examples[0], true);
  }
}

init().catch((err) => {
  setStatus("err", "Init failed");
  consoleOutputEl.className = "console-pre is-error";
  consoleOutputEl.textContent = `Failed to initialize static playground: ${err}`;
});
