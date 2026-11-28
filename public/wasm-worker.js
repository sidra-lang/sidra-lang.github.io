// Geisha Wasm32 Sandbox Worker
// Executes compiled Geisha WebAssembly modules in an isolated browser worker
// so infinite loops or traps never freeze the main UI thread.

const decoder = new TextDecoder("utf-8");

function makeMathImports() {
  return {
    sin: Math.sin,
    cos: Math.cos,
    tan: Math.tan,
    atan2: Math.atan2,
    exp: Math.exp,
    log: Math.log,
    sqrt: Math.sqrt,
    pow: Math.pow,
    tanh: Math.tanh,
    floor: Math.floor,
    ceil: Math.ceil,
    fabs: Math.abs,
    fma: (a, b, c) => a * b + c,
    sinf: Math.sin,
    cosf: Math.cos,
    tanf: Math.tan,
    expf: Math.exp,
    logf: Math.log,
    sqrtf: Math.sqrt,
    powf: Math.pow,
    tanhf: Math.tanh,
    floorf: Math.floor,
    ceilf: Math.ceil,
    fabsf: Math.abs,
    fmaf: (a, b, c) => a * b + c,
  };
}

self.onmessage = async (event) => {
  const { bytes } = event.data;
  const logs = [];
  let memory = null;

  const t0 = performance.now();
  try {
    const mod = await WebAssembly.compile(bytes);
    const imports = {
      env: {
        ...makeMathImports(),
        gs_log(ptr, len) {
          if (!memory) return;
          const slice = new Uint8Array(memory.buffer, ptr >>> 0, len >>> 0);
          logs.push(decoder.decode(slice));
        },
        // No-op stubs if a canvas module is run in console-only mode
        gs_canvas_clear() {},
        gs_canvas_circle() {},
        gs_canvas_ring() {},
        gs_canvas_line() {},
      },
    };

    const instance = await WebAssembly.instantiate(mod, imports);
    memory = instance.exports.memory;

    if (typeof instance.exports.__geisha_init === "function") {
      instance.exports.__geisha_init();
    }

    const runMs = Math.max(0.1, Number((performance.now() - t0).toFixed(2)));
    const heapLive =
      typeof instance.exports.gs_wasm_heap_live === "function"
        ? instance.exports.gs_wasm_heap_live() >>> 0
        : 0;
    const heapUsed =
      typeof instance.exports.gs_wasm_heap_used === "function"
        ? instance.exports.gs_wasm_heap_used() >>> 0
        : 0;

    self.postMessage({
      ok: true,
      logs,
      runMs,
      heapLive,
      heapUsed,
    });
  } catch (err) {
    const runMs = Math.max(0.1, Number((performance.now() - t0).toFixed(2)));
    self.postMessage({
      ok: false,
      logs,
      runMs,
      error: err && err.message ? err.message : String(err),
    });
  }
};
