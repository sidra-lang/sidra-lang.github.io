import fs from "node:fs/promises";
import path from "node:path";
import crypto from "node:crypto";
import { execFile } from "node:child_process";
import { promisify } from "node:util";
import { fileURLToPath } from "node:url";

const execFileAsync = promisify(execFile);
const __dirname = path.dirname(fileURLToPath(import.meta.url));
const EXAMPLES_DIR = path.join(__dirname, "examples");
const PREBUILT_DIR = path.join(__dirname, "public", "prebuilt");

const GEISHA_BIN =
  process.env.GEISHA_BIN ||
  path.join(__dirname, "..", "geisha-wt", "build", "geisha2");
const WASM_RT =
  process.env.WASM_RT ||
  path.join(__dirname, "..", "geisha-wt", "build", "wasm_rt.o");

const EXAMPLE_META = [
  {
    id: "adt-concepts",
    file: "01_adt_concepts.gsa",
    title: "ADTs & Concepts",
    mode: "console",
    summary:
      "Hindley-Milner type inference, open Concepts/Instances, ADTs, and Maranget exhaustive matching.",
  },
  {
    id: "scoped-arena",
    file: "02_scoped_arena.gsa",
    title: "$Scoped Arena",
    mode: "console",
    summary:
      "Deterministic scratch Arena with compile-time $Scoped lifetime enforcement preventing use-after-return.",
  },
  {
    id: "send-concurrency",
    file: "03_send_concurrency.gsa",
    title: "Send Parallel",
    mode: "console",
    summary:
      "Coinductive Send checking on parTabulate closures—uncomment the Cell capture to test static race rejection.",
  },
  {
    id: "json-result",
    file: "04_json_result.gsa",
    title: "JSON & Result ?",
    mode: "console",
    summary:
      "Built-in std.json parser/pretty-printer paired with algebraic Result<a, e> and ? early-return propagation.",
  },
  {
    id: "wasm-canvas",
    file: "05_wasm_canvas.gsa",
    title: "Canvas 60fps",
    mode: "canvas",
    summary:
      "Pure Geisha compiled via LLVM 20 to a ~6.7 KB wasm32 module driving a live 60fps HTML5 Canvas2D rosette.",
  },
];

function extractExports(code) {
  const out = [];
  const re = /\bpub\s+extern\s+"([A-Za-z_][A-Za-z0-9_]*)"\s+def\b/g;
  let m;
  while ((m = re.exec(code)) !== null) out.push(m[1]);
  return out;
}

await fs.mkdir(PREBUILT_DIR, { recursive: true });

const manifest = [];
for (const meta of EXAMPLE_META) {
  const srcPath = path.join(EXAMPLES_DIR, meta.file);
  const code = await fs.readFile(srcPath, "utf8");
  const exports = extractExports(code);
  const wasmFile = `${meta.id}.wasm`;
  const irFile = `${meta.id}.ll`;
  const wasmOut = path.join(PREBUILT_DIR, wasmFile);
  const irOut = path.join(PREBUILT_DIR, irFile);

  const args = ["--target", "wasm32", "--runtime", WASM_RT];
  for (const exp of exports) args.push("--export", exp);
  args.push("-o", wasmOut, srcPath);

  await execFileAsync(GEISHA_BIN, args);
  const irRes = await execFileAsync(GEISHA_BIN, ["-e", "--target", "wasm32", srcPath], {
    maxBuffer: 8 * 1024 * 1024,
  });
  await fs.writeFile(irOut, irRes.stdout, "utf8");
  const stat = await fs.stat(wasmOut);
  const sha256 = crypto.createHash("sha256").update(code, "utf8").digest("hex");

  manifest.push({
    ...meta,
    code,
    sha256,
    wasmUrl: `/prebuilt/${wasmFile}`,
    irUrl: `/prebuilt/${irFile}`,
    wasmBytes: stat.size,
    exports,
    hasCanvas: exports.includes("gs_frame"),
  });
  console.log(`Built ${wasmFile} (${stat.size} B) + ${irFile}`);
}

await fs.writeFile(
  path.join(PREBUILT_DIR, "examples.json"),
  JSON.stringify({ examples: manifest }, null, 2),
  "utf8"
);
console.log("Wrote public/prebuilt/examples.json");
