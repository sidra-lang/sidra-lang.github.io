import fs from "node:fs/promises";
import path from "node:path";
import os from "node:os";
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
      "Hindley-Milner inference, Generic deriving, open Concepts/Instances, `for..in`, and exhaustive matching.",
  },
  {
    id: "scoped-arena",
    file: "02_scoped_arena.sdr",
    title: "$Scoped",
    mode: "console",
    summary:
      "Deterministic $Scoped stack scratchpad with RawPtr and compile-time lifetime enforcement preventing escape.",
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
      "Algebraic Result<a, e> with `?` early-return propagation and functional record update (`..base`).",
  },
  {
    id: "verified-contracts",
    file: "06_verified_contracts.sdr",
    title: "Contracts",
    mode: "console",
    summary:
      "In-place `verified def` with requires/ensures/invariant/decreases proved by Z3 (`sidra verify`) and checked live.",
  },
  {
    id: "wasm-canvas",
    file: "05_wasm_canvas.sdr",
    title: "Canvas 60fps",
    mode: "canvas",
    summary:
      "Pure Sidra compiled to zero-dependency ES Module / LLVM 20 IR driving a live 60fps HTML5 Canvas2D rosette.",
  },
];

function extractExports(code) {
  const out = [];
  const re = /\bpub\s+(?:extern\s+"([A-Za-z_][A-Za-z0-9_]*)"\s+)?def\s+([A-Za-z_][A-Za-z0-9_]*)\b/g;
  let m;
  while ((m = re.exec(code)) !== null) out.push(m[1] || m[2]);
  return out;
}

async function findCachedPkgSrc(cacheDir, prefix) {
  const entries = await fs.readdir(cacheDir);
  const matches = entries.filter((e) => e.startsWith(prefix)).sort();
  if (matches.length === 0) {
    throw new Error(`Cached package '${prefix}*' not found in ${cacheDir}`);
  }
  return path.join(cacheDir, matches[matches.length - 1], "src");
}

function patchSingleThreadedMvar(jsSource) {
  // The self-hosted compiler uses std.conc.MVar for thread-safe diagnostic state on native
  // multi-core builds; on single-threaded --target js, lower those MVar primitives to a plain box.
  let src = jsSource;
  src = src.replace(
    /void \(([^;]+)\);\n(\s*)([^\n]*?)\(\(\) => \{ throw new Error\("Sidra JS target does not support blocking multicore primitive '__concMVarNew'"\); \}\)\(\);/g,
    "$2$3{ v: $1 };"
  );
  src = src.replace(
    /void \(([^;]+)\);\n(\s*)([^\n]*?)\(\(\) => \{ throw new Error\("Sidra JS target does not support blocking multicore primitive '__concMVar(?:Read|Take)'"\); \}\)\(\);/g,
    "$2$3($1).v;"
  );
  src = src.replace(
    /void \(([^;]+)\);\n\s*void \(([^;]+)\);\n(\s*)([^\n]*?)\(\(\) => \{ throw new Error\("Sidra JS target does not support blocking multicore primitive '__concMVarPut'"\); \}\)\(\);/g,
    "$3$4(($1).v = ($2), undefined);"
  );
  return src;
}

async function buildBrowserCompiler() {
  const sidraRepo = process.env.SIDRA_REPO || path.join(os.homedir(), "code", "sidra.sdr");
  const cacheDir = path.join(os.homedir(), ".sidra", "cache", "p");
  const parsecSrc = await findCachedPkgSrc(cacheDir, "parsec-0_4_0-");
  const jsonSrc = await findCachedPkgSrc(cacheDir, "json-0_2_0-");
  const tomlSrc = await findCachedPkgSrc(cacheDir, "toml-0_2_0-");
  const outPath = path.join(PREBUILT_DIR, "sidra-compiler.mjs");

  const args = [
    "--target", "js",
    "--dev",
    "--no-dts",
    "--src-root", path.join(sidraRepo, "src"),
    "--pkg", `parsec=${parsecSrc}`,
    "--pkg", `json=${jsonSrc}`,
    "--pkg", `toml=${tomlSrc}`,
    "--dep", "parsec=parsec",
    "--dep", "json=json",
    "--dep", "toml=toml",
    "--dep", "json:parsec=parsec",
    "--dep", "toml:parsec=parsec",
    "--export", "sidraCheck",
    "--export", "sidraCompileJs",
    "--export", "sidraEmitIr",
    "-o", outPath,
    path.join(__dirname, "playground_compiler.sdr"),
  ];
  await execFileAsync(SIDRA_BIN, args, { maxBuffer: 64 * 1024 * 1024 });
  const raw = await fs.readFile(outPath, "utf8");
  const patched = patchSingleThreadedMvar(raw);
  await fs.writeFile(outPath, patched, "utf8");
  const stat = await fs.stat(outPath);
  console.log(`Built sidra-compiler.mjs (${(stat.size / (1024 * 1024)).toFixed(1)} MB)`);
}

await fs.mkdir(PREBUILT_DIR, { recursive: true });

if (process.argv.includes("--compiler")) {
  await buildBrowserCompiler();
}

const manifest = [];
for (const meta of EXAMPLE_META) {
  const srcPath = path.join(EXAMPLES_DIR, meta.file);
  const code = await fs.readFile(srcPath, "utf8");
  const exports = extractExports(code);
  const jsFile = `${meta.id}.mjs`;
  const irFile = `${meta.id}.ll`;
  const jsOut = path.join(PREBUILT_DIR, jsFile);
  const irOut = path.join(PREBUILT_DIR, irFile);

  const args = ["--target", "js", "--contracts=check", "--no-dts"];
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
