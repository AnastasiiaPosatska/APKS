---
name: create-actions
description: "Create GitHub Actions CI workflow and Node.js CI automation for lab1-typescript."
agent: build-engineer
---

# Create GitHub Actions Command

## Preconditions

- The `github-actions` skill is available at `.github/skills/github-actions/SKILL.md`.
- `package.json` and `package-lock.json` exist and include required npm scripts.
- Source, build, and test configuration is present or can be diagnosed as missing.
- No workflow secrets or credentials are required for basic build and test validation.

## Actions

1. Read `.github/skills/github-actions/SKILL.md` and follow it.
2. Create `scripts/ci.mjs` to perform dependency installation, build, and tests using Node.js child processes.
3. The script must run `npm ci`, build through the project scripts, and run Vitest/check validation.
4. The script must capture output, stop at the first failure, and propagate a non-zero exit code.
5. Create `.github/workflows/ci.yml` with one `ci` job and matrix entries:
   - `ubuntu-latest`
   - `windows-latest`
   - `macos-latest`
6. Configure push triggers for `develop`, `master`, and `feature/**`.
7. Configure pull request triggers for `develop` and `master`.
8. Add checkout, setup-node, npm cache, `npm run ci`, and upload-artifact steps.
9. Upload `build/` under a matrix-specific artifact name and configure missing artifact files to fail.
10. Keep every dependency/build/test operation in Node.js scripts or npm scripts rather than long workflow shell chains.
11. Update `package.json` so the `ci` script is `node scripts/ci.mjs` unless it already exactly matches this implementation.

## Expected files

```text
scripts/ci.mjs
.github/workflows/ci.yml
```

## Verification commands

```powershell
node scripts\ci.mjs
npm run ci
Test-Path .\scripts\ci.mjs
Test-Path .\.github\workflows\ci.yml
```

When tools allow local workflow validation, parse the YAML and inspect the trigger, matrix, checkout, setup-node, CI, and artifact sections.

## Error handling

- Stop if `package-lock.json` is missing; do not replace `npm ci` with an unrepeatable install.
- If any child process exits non-zero, print its output and stop with a non-zero exit code.
- If the workflow YAML is malformed or missing required triggers/matrix entries, report each defect.
- If `build/` is missing after build, fail artifact validation.
- Do not use `|| true`, ignored exits, secret echoing, or publish credentials.
- Do not commit or push workflow changes.

## Expected result

The workflow contains exactly one matrix job for Windows, Linux, and macOS. Push and pull request branch filters match the requirements, `npm run ci` runs project validation, and `build/` is uploaded as an artifact. All CI logic remains fail-fast and propagates failures.

## Notes

- The project root is the current workspace root; `package.json`, `package-lock.json`, `src/`, `scripts/`, and `build/` are located there.
