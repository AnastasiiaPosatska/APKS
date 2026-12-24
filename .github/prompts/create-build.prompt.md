---
name: create-build
description: "Configure TypeScript, npm, Vitest, build scripts, cross-platform launchers, and verify the lab1-typescript build."
agent: build-engineer
---

# Create Build Command

## Preconditions

- The `build-and-test` skill is available at `.github/skills/build-and-test/SKILL.md`.
- Node.js and npm are installed and available on `PATH`.
- The project scaffold and `src/hello.ts` plus `src/math.ts` exist.
- `package-lock.json` may be absent before dependency installation.
- Existing generated `build/` or `node_modules/` content may be recreated only by normal npm/build operations.

## Actions

1. Read `.github/skills/build-and-test/SKILL.md` and follow it.
2. Create or update `package.json` with scripts:
   - `build`: compile TypeScript and create launchers.
   - `start`: run `build/hello.js`.
   - `test`: run Vitest once.
   - `check`: execute build and test validation via a Node.js script.
   - `ci`: execute the complete repeatable CI validation sequence.
3. Create `tsconfig.json` with strict TypeScript checking and output to `build/`.
4. Create `tests/math.test.ts` with Vitest suite `BasicAddition` and assertions:
   - `add(2, 3)` equals `5`.
   - `add(-2, 3)` equals `1`.
5. Create `scripts/create-launchers.mjs` to compile TypeScript, emit `build/hello.js`, verify output, and create `build/hello` and `build/hello.cmd`.
6. Create `scripts/check.mjs` for fail-fast build and test execution with non-zero exit propagation.
7. Make POSIX launchers executable on Linux/macOS and ensure every launcher resolves Node.js and `hello.js` independently of the caller's current directory.
8. Install dependencies using npm and generate `package-lock.json`.
9. Run build, test, check, and start operations.

## Expected files

```text
package.json
package-lock.json
tsconfig.json
tests/math.test.ts
scripts/create-launchers.mjs
scripts/check.mjs
build/hello.js
build/hello
build/hello.cmd
```

The `tsconfig.json` filename must be exactly `tsconfig.json`.

## Verification commands

```powershell
npm ci
npm run build
npm test
npm run check
npm run ci
npm start
node .\build\hello.js
Test-Path .\build\hello.js
Test-Path .\build\hello
Test-Path .\build\hello.cmd
```

Verify the start command prints exactly `Hello World` and Vitest reports suite `BasicAddition` with two passing assertions.

## Error handling

- If Node.js or npm is unavailable, stop and report the missing prerequisite.
- If dependency installation fails, print npm output and stop without masking the error.
- If TypeScript compilation fails, report file and diagnostic information; do not weaken strict settings.
- If Vitest fails, report the suite and assertion; do not alter tests to force a pass.
- If a launcher cannot be created or cannot run outside the project directory, report the platform-specific failure.
- Propagate the original non-zero exit code or return exit code 1 from Node.js scripts.
- Do not delete unrelated source or configuration files.

## Expected result

A valid TypeScript/Vitest setup exists. Dependencies are installed, `package-lock.json` is created, strict compilation emits `build/`, launchers exist for all platforms, two BasicAddition tests pass, and `npm start`/the Hello launcher prints `Hello World`.
