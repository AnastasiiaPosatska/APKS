---
name: build-and-test
description: "Configure TypeScript, npm scripts, Vitest, cross-platform launchers, build output, and repeatable local and CI validation for lab1-typescript."
---

# Build and Test

## Purpose

Complete the build and test configuration for `lab1-typescript`. Compile TypeScript into `build/`, generate launchers for Linux, macOS, and Windows, and provide deterministic npm scripts and Vitest coverage for the `add` function.

## When to use

- `package.json`, `tsconfig.json`, tests, or build scripts need to be created.
- TypeScript must emit JavaScript into `build/`.
- Cross-platform executable launchers are required.
- Vitest tests must cover basic addition behavior.
- A local build/test/check/CI workflow needs npm entry points.

## Input parameters

- **project_root:** The current workspace root.
- **project_name:** `lab1-typescript`.
- **source_directory:** `src/`.
- **test_directory:** `tests/`.
- **build_directory:** `build/`.
- **test_framework:** Vitest.
- **Node.js runtime:** The launchers must invoke Node.js.
- **working_directory:** Launchers must work regardless of the caller's current directory.
- **npm_scripts:** `build`, `start`, `test`, `check`, and `ci`.

## Execution steps

1. Inspect or create `package.json` and pin a current compatible TypeScript, Vitest, and Node.js package setup. Include scripts:

```json
{
  "build": "node scripts/create-launchers.mjs",
  "start": "node build/hello.js",
  "test": "vitest run",
  "check": "node scripts/check.mjs",
  "ci": "node scripts/check.mjs"
}
```

Use this only as a script model; the implementation should compile TypeScript before creating launchers.

2. Create or update `tsconfig.json` so TypeScript reads `src/**/*.ts`, emits to `build/`, produces Node-compatible JavaScript, enables `strict`, and does not emit declaration or source map files unless explicitly needed.
3. Create `tests/math.test.ts` with Vitest suite name `BasicAddition`:

```typescript
describe("BasicAddition", () => {
  // assert add(2, 3) === 5
  // assert add(-2, 3) === 1
});
```

4. Create `scripts/create-launchers.mjs` to run the TypeScript compiler, clean stale build output only as part of the build directory, verify `build/hello.js`, and create:

```text
build/hello
build/hello.cmd
```

5. Generate `build/hello` for Linux/macOS with a POSIX shebang and a Node command based on the script's absolute directory. Generate `build/hello.cmd` for Windows with a directory-based Node command. Do not resolve against `process.cwd()`.
6. Make `build/hello` executable on Linux/macOS.
7. Create `scripts/check.mjs` to execute build and tests with visible output. It must stop at the first failure and set `process.exitCode` or call `process.exit(1)` after a failed child process.
8. Create `package-lock.json` with `npm install` or `npm ci`; do not hand-write a lockfile if dependencies are not installed.
9. Run `npm run build`, `npm start`, `npm test`, `npm run check`, and `npm run ci` as validation. Run platform launchers on their respective operating systems.

## Expected output

```text
lab1-typescript/
├── package.json
├── package-lock.json
├── tsconfig.json
├── tests/
│   └── math.test.ts
├── scripts/
│   ├── create-launchers.mjs
│   └── check.mjs
└── build/
    ├── hello.js
    ├── hello
    └── hello.cmd
```

Vitest must run a suite named `BasicAddition` with two passing assertions:

- `add(2, 3) === 5`
- `add(-2, 3) === 1`

## Validation

- `package.json` parses and contains exactly the required scripts: `build`, `start`, `test`, `check`, and `ci`.
- `package-lock.json` is generated consistently and reflects installed dependencies.
- `tsc`/the build script emits `build/hello.js` and compiled project JavaScript.
- `build/hello.js` prints `Hello World`.
- `build/hello` and `build/hello.cmd` exist and use paths derived from their own build directory, not the caller's working directory.
- Linux/macOS launcher is executable and invokes Node.js successfully from outside the project directory.
- Windows launcher invokes Node.js successfully from outside the project directory.
- Vitest discovers `tests/math.test.ts`, executes suite `BasicAddition`, and reports both assertions passed.
- `scripts/check.mjs` uses fail-fast behavior and returns non-zero on build or test failure.
- `npm run ci` compiles and tests successfully from a clean dependency state.

## Error handling

- Stop TypeScript compilation and launcher creation on any compiler error.
- Stop Vitest immediately according to test process status and report failing suite/assertion details.
- Re-run only with evidence-based fixes; do not mask failures or weaken strict mode.
- If Node.js, npm, dependencies, TypeScript, or Vitest are unavailable, report the missing prerequisite.
- If a child process fails, preserve and print its output and propagate exit code 1 or the original non-zero code.
- Never use shell-dependent path joining or a launcher path based on the process working directory.
- Never delete files outside `build/` during cleanup.

## Example input

```text
Configure build and Vitest automation for lab1-typescript and verify the add function.
```

## Example output

```text
Created package.json and package-lock.json
Created tsconfig.json
Created tests/math.test.ts with BasicAddition
Created scripts/create-launchers.mjs
Created scripts/check.mjs
Built build/hello.js and cross-platform launchers
npm run ci: passed
Vitest BasicAddition: 2 passed
```
