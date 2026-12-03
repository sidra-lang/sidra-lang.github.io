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

const SIDRA_BIN = process.env.SIDRA_BIN || "sidra";

const EXAMPLE_META = [
  {
    id: "adt-concepts",
    file: "01_adt_concepts.sdr",
    title: "ADTs & Concepts",
    mode: "console",
    summary:
      "Hindley-Milner type inference, open Concepts/Instances, ADTs, and Maranget exhaustive matching.",
  },
  {
    id: "scoped-arena",
    file: "02_scoped_arena.sdr",
    title: "$Scoped Scratch",
    mode: "console",
    summary:
      "Deterministic $Scoped stack scratchpad with compile-time lifetime enforcement preventing use-after-return.",
  },
  {
    id: "send-concurrency",
    file: "03_send_concurrency.sdr",
    title: "Send Parallel",
    mode: "console",
    summary:
      "Coinductive Send checking on parTabulate closures—uncomment the Cell capture to test static race rejection.",
  },
  {
    id: "json-result",
    file: "04_json_result.sdr",
    title: "Result & ?",
    mode: "console",
    summary:
      "Algebraic Result<a, e> paired with ? early-return propagation and exhaustive pattern matching.",
  },
  {
    id: "wasm-canvas",
    file: "05_wasm_canvas.sdr",
    title: "Canvas 60fps",
    mode: "canvas",
    summary:
      "Pure Sidra compiled to ES module / LLVM IR driving a live 60fps HTML5 Canvas2D rosette.",
  },
];

function extractExports(code) {
  const out = [];
  const re = /\bpub\s+(?:extern\s+"([A-Za-z_][A-Za-z0-9_]*)"\s+)?def\s+([A-Za-z_][A-Za-z0-9_]*)\b/g;
  let m;
  while ((m = re.exec(code)) !== null) out.push(m[1] || m[2]);
  return out;
}

await fs.mkdir(PREBUILT_DIR, { recursive: true });

const manifest = [];
for (const meta of EXAMPLE_META) {
  const srcPath = path.join(EXAMPLES_DIR, meta.file);
  const code = await fs.readFile(srcPath, "utf8");
  const exports = extractExports(code);
  const jsFile = `${meta.id}.mjs`;
  const irFile = `${meta.id}.ll`;
  const jsOut = path.join(PREBUILT_DIR, jsFile);
  const irOut = path.join(PREBUILT_DIR, irFile);

  const args = ["--target", "js", "--no-dts"];
  for (const exp of exports) args.push("--export", exp);
  args.push("-o", jsOut, srcPath);

  await execFileAsync(SIDRA_BIN, args);
  const irRes = await execFileAsync(SIDRA_BIN, ["-e", srcPath], {
    maxBuffer: 16 * 1024 * 1024,
  });
  await fs.writeFile(irOut, irRes.stdout, "utf8");
  const stat = await fs.stat(jsOut);
  const sha256 = crypto.createHash("sha256").update(code, "utf8").digest("hex");

  manifest.push({
    ...meta,
    code,
    sha256,
    jsUrl: `/prebuilt/${jsFile}`,
    irUrl: `/prebuilt/${irFile}`,
    bundleBytes: stat.size,
    exports,
    hasCanvas: exports.includes("sdr_frame"),
  });
  console.log(`Built ${jsFile} (${stat.size} B) + ${irFile}`);
}

await fs.writeFile(
  path.join(PREBUILT_DIR, "examples.json"),
  JSON.stringify({ examples: manifest }, null, 2),
  "utf8"
);
console.log("Wrote public/prebuilt/examples.json");
