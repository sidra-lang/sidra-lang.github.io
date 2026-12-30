// Sidra Client-Side Playground Host (`public/prebuilt/sidra-playground.mjs`)
// Zero-dependency ES Module host for the self-hosted Sidra compiler (`sidra-compiler.mjs`).

export async function createSidraPlayground(compilerUrl = "/prebuilt/sidra-compiler.mjs") {
  // Safe browser/Node no-op stubs for native POSIX/stdlib externs referenced by compiler diagnostics
  const stubs = {
    sdr_sys_realpath: () => null,
    sdr_sys_is_dir: () => 0,
    sdr_sys_file_size: () => -1n,
    sdr_sys_file_mtime_ms: () => -1n,
    free: () => {},
  };
  for (const [k, fn] of Object.entries(stubs)) {
    if (typeof globalThis[k] !== "function") globalThis[k] = fn;
  }
  const compiler = await import(compilerUrl);

  function check(source) {
    const raw = compiler.sidraCheck(String(source ?? ""));
    if (raw === "OK") return { ok: true, error: null };
    return {
      ok: false,
      error: raw.startsWith("ERR:") ? raw.slice(4) : raw,
    };
  }

  function compileJs(source) {
    const raw = compiler.sidraCompileJs(String(source ?? ""));
    if (raw.startsWith("OK:")) return { ok: true, js: raw.slice(3), error: null };
    return {
      ok: false,
      js: "",
      error: raw.startsWith("ERR:") ? raw.slice(4) : raw,
    };
  }

  function emitIr(source) {
    const t0 = performance.now();
    const raw = compiler.sidraEmitIr(String(source ?? ""));
    const durationMs = Math.max(0.1, Number((performance.now() - t0).toFixed(1)));
    if (raw.startsWith("OK:")) {
      const ir = raw.slice(3);
      return { ok: true, ir, irLines: ir.split("\n").length, durationMs };
    }
    return {
      ok: false,
      error: raw.startsWith("ERR:") ? raw.slice(4) : raw,
      durationMs,
    };
  }

  async function runJs(source) {
    const compiled = compileJs(source);
    if (!compiled.ok) return { ok: false, error: compiled.error, stdout: [] };
    return runJsCode(compiled.js);
  }

  async function runJsCode(jsCode) {
    const stdout = [];
    const prevPrint = globalThis.__sidra_print;
    globalThis.__sidra_print = (line) => stdout.push(String(line));
    try {
      const runnable =
        jsCode
          .replace(/^\s*export\s*\{([^}]*)\}\s*;?\s*$/gm, (_, specList) =>
            specList
              .split(",")
              .map((s) => s.trim())
              .filter(Boolean)
              .map((spec) => {
                const m = spec.match(/^([A-Za-z_$][\w$]*)\s+as\s+([A-Za-z_$][\w$]*)$/);
                return m && m[1] !== m[2] ? `const ${m[2]} = ${m[1]};` : "";
              })
              .filter(Boolean)
              .join("\n")
          )
          .replace(/^\s*export\s+default\s+/gm, "")
          .replace(/^\s*export\s+(?=(?:async\s+)?(?:function|const|let|var|class)\b)/gm, "") +
        '\nif (typeof main === "function") main();\n';
      const fn = new Function(runnable);
      fn();
      return { ok: true, stdout, js: jsCode };
    } catch (err) {
      return {
        ok: false,
        error: String(err && err.stack ? err.stack : err),
        stdout,
        js: jsCode,
      };
    } finally {
      if (prevPrint === undefined) delete globalThis.__sidra_print;
      else globalThis.__sidra_print = prevPrint;
    }
  }

  return { check, compileJs, emitIr, runJs, runJsCode };
}
