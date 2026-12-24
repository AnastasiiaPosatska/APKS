import { spawnSync } from "node:child_process";
import { chmod, mkdir, rm, writeFile } from "node:fs/promises";
import { fileURLToPath } from "node:url";
import path from "node:path";

const projectRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const buildDir = path.join(projectRoot, "build");

await rm(buildDir, { recursive: true, force: true });
await mkdir(buildDir, { recursive: true });

const tscJs = path.join(projectRoot, "node_modules", "typescript", "bin", "tsc");
const tsc = spawnSync(process.execPath, [tscJs, "-p", "tsconfig.json"], {
  cwd: projectRoot,
  stdio: "inherit",
  shell: false,
});
if (tsc.status !== 0) process.exit(tsc.status ?? 1);

const helloJs = path.join(buildDir, "hello.js");
try {
  await (await import("node:fs/promises")).access(helloJs);
} catch {
  console.error(`Missing compiled entry point: ${helloJs}`);
  process.exit(1);
}

const posixLauncher = `#!/usr/bin/env sh
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
exec node "$SCRIPT_DIR/hello.js" "$@"
`;
await writeFile(path.join(buildDir, "hello"), posixLauncher, "utf8");
await chmod(path.join(buildDir, "hello"), 0o755);

const windowsLauncher = `@echo off
set "SCRIPT_DIR=%~dp0"
node "%SCRIPT_DIR%hello.js" %*
exit /b %errorlevel%
`;
await writeFile(path.join(buildDir, "hello.cmd"), windowsLauncher, "utf8");
