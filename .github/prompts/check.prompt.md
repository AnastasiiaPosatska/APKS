---
name: check
description: "Perform a read-only structural and build validation of the lab1-typescript project and report CHECK PASSED or CHECK FAILED."
agent: build-engineer
---

# Check Command

## Preconditions

- Do not modify source code or tracked files.
- Dependency installation uses `npm ci` and must not require modifying `package-lock.json`.
- Build output may be generated under `build/` for validation.
- No commit, push, force push, reset, clean, deletion, or secret publication is permitted.
- Required tools: Git, Node.js, npm, and project dependencies declared by the lockfile.

## Actions

1. Verify the build engineer manifest exists:
   - `.github/agents/build-engineer.agent.md`
2. Verify all three skills exist:
   - `.github/skills/project-scaffold/SKILL.md`
   - `.github/skills/build-and-test/SKILL.md`
   - `.github/skills/github-actions/SKILL.md`
3. Verify all command prompt files exist in `.github/prompts/`:
   - `git-init.prompt.md`
   - `create-project.prompt.md`
   - `create-build.prompt.md`
   - `create-actions.prompt.md`
   - `check.prompt.md`
   - `init.prompt.md`
4. Verify project files:
   - `src/hello.ts`
   - `src/math.ts`
   - `README.md`
   - `package.json`
   - `package-lock.json`
   - `tsconfig.json`
   - `tests/math.test.ts`
   - `scripts/create-launchers.mjs`
   - `scripts/check.mjs`
   - `.github/workflows/ci.yml`
   - `scripts/ci.mjs`
   - `.gitignore`
5. Inspect package scripts for `build`, `start`, `test`, `check`, and `ci`.
6. Inspect `tests/math.test.ts` for suite `BasicAddition` and assertions for `add(2, 3) === 5` and `add(-2, 3) === 1`.
7. Inspect workflow YAML for one `ci` job, all three OS matrix values, correct push/Pull Request branches, checkout, setup-node, `npm run ci`, and upload-artifact.
8. Run `git check-ignore -v build/ node_modules/` and confirm both paths are ignored.
9. Run `git status --porcelain` and identify unexpected tracked modifications or newly tracked generated files.
10. Execute `npm ci` and `npm run check` from the current workspace project root.
11. Verify `build/hello.js`, `build/hello`, and `build/hello.cmd` exist.
12. Run `npm start` or `node build/hello.js` and verify exact output `Hello World`.
13. Verify tests pass and compilation succeeds.

## Expected files

No new source files or tracked configuration changes should be required; generated output is limited to dependency/build/cache locations permitted by `.gitignore`.

Required checks cover the manifest, all skills, all prompts, project source, test, scripts, configuration, workflow, and ignore rules.

## Verification commands

```powershell
git check-ignore -v build/ node_modules/
git status --porcelain
npm ci
npm run check
npm test
npm run build
npm start
node .\build\hello.js
Test-Path .\build\hello.js
Test-Path .\build\hello
Test-Path .\build\hello.cmd
```

## Error handling

- At the first failed precondition or verification, stop and print `CHECK FAILED` followed by the exact check and diagnostic.
- Do not modify source or tracked files to repair a failure.
- Preserve the original process exit code or return 1 where details are unavailable.
- If a file is missing, list the relative path.
- If `build/` or `node_modules/` is tracked or not ignored, report the Git check result and do not delete the tracked entries.
- If npm dependencies, build, tests, or Hello output fail, print npm/test/compiler output and stop.
- Do not perform commits or pushes.

## Expected result

On total success, print `CHECK PASSED` and a concise report containing manifest/skill/prompt presence, Git ignore status, dependency installation, build, tests, launchers, and Hello World output. On failure, print `CHECK FAILED` and the failed check.
