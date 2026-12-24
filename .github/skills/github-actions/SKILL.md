---
name: github-actions
description: "Create GitHub Actions CI for lab1-typescript with a cross-platform matrix, Node.js setup, npm CI validation, artifacts, and Node.js automation scripts."
---

# GitHub Actions

## Purpose

Create repeatable GitHub Actions automation for `lab1-typescript`. Keep dependency installation, build, test, and validation logic in Node.js scripts rather than embedding shell chains in workflow YAML.

## When to use

- A `.github/workflows/ci.yml` workflow is required.
- CI must run on Ubuntu, Windows, and macOS.
- Push and pull request branch rules need to match project conventions.
- Build/test logic should be reusable outside GitHub Actions.
- CI artifacts must be uploaded after successful validation.

## Input parameters

- **workflow_file:** `.github/workflows/ci.yml`.
- **ci_script:** `scripts/ci.mjs`.
- **package_entrypoint:** `npm run ci`.
- **operating_system_matrix:** `ubuntu-latest`, `windows-latest`, `macos-latest`.
- **Node.js version:** The project's supported Node.js LTS version.
- **target_branches:** `develop` and `master`.
- **feature_branches:** `feature/**` for push events.
- **artifact:** Compiled `build/` directory and generated launchers.
- **project_root:** The current workspace root; `scripts/ci.mjs` and `package-lock.json` are located there.

## Execution steps

1. Create `.github/workflows/ci.yml` with workflow triggers:

```yaml
on:
  push:
    branches:
      - develop
      - master
      - "feature/**"
  pull_request:
    branches:
      - develop
      - master
```

Use the correct YAML syntax supported by GitHub Actions.

2. Define one job named `ci` with `runs-on: ${{ matrix.os }}` and a matrix containing all three operating systems:

```yaml
strategy:
  fail-fast: false
  matrix:
    os:
      - ubuntu-latest
      - windows-latest
      - macos-latest
```

3. Add `actions/checkout` and `actions/setup-node` steps. Cache npm dependencies by using the setup action's npm cache and requiring `package-lock.json`.
4. Add a step to run the Node.js CI script:

```yaml
- name: Run CI
  run: npm run ci
```

Keep dependency installation and every build/test operation inside `scripts/ci.mjs`, while `npm run ci` remains the workflow entry point.

5. Create `scripts/ci.mjs` that:
   - Resolves all project paths using `import.meta.url` or `fileURLToPath`, never the user's process directory.
   - Runs `npm ci` for a lockfile-based clean install.
   - Runs the build script.
   - Runs Vitest through npm or the local Vitest executable.
   - Runs `scripts/check.mjs` if it is part of the project validation chain.
   - Captures child-process output and stops at the first failure.
   - Returns 1 or the original non-zero exit status for any failed operation.

6. Configure upload-artifact after successful CI steps. Upload `build/` and retain a useful artifact name for the operating system matrix, for example `lab1-typescript-${{ matrix.os }}`.
7. Set upload behavior so missing build files fail the job instead of silently succeeding.
8. Keep workflow permissions minimal and do not add credentials, long-lived tokens, or secrets for npm build/test operations.
9. Validate the workflow syntax and execute the CI script locally if dependencies and the required project files are available.

## Expected output

```text
.github/
├── agents/
├── skills/
└── workflows/
    └── ci.yml
scripts/
└── ci.mjs
```

The workflow must trigger on pushes to `develop`, `master`, and `feature/**`, and pull requests targeting `develop` or `master`. It must run one matrix job on Ubuntu, Windows, and macOS, then upload the generated build artifact.

## Validation

- Confirm `.github/workflows/ci.yml` exists and parses as valid YAML.
- Confirm push rules include `develop`, `master`, and `feature/**`.
- Confirm pull request rules include `develop` and `master`.
- Confirm exactly one job contains all three requested matrix values.
- Confirm the workflow uses checkout and setup-node actions.
- Confirm setup-node selects an appropriate Node.js LTS version and npm cache configuration.
- Confirm `npm run ci` is invoked, not an ad-hoc long shell command.
- Confirm `scripts/ci.mjs` performs dependency installation, build, and tests outside workflow YAML.
- Confirm upload-artifact is present and points to `build/` or an equivalent defined artifact path.
- Confirm every CI subprocess failure produces a non-zero exit code.
- Test the workflow path locally where possible without making real GitHub API calls.

## Error handling

- If `package-lock.json` is absent, stop and require a lockfile instead of running an unrepeatable install.
- If `npm ci`, build, or tests fail, print the captured output and propagate a non-zero status.
- If a platform-specific shell or executable is unavailable, report the exact platform and command.
- If `build/` or launchers are missing after build, fail artifact validation.
- If workflow YAML contains invalid triggers, matrix entries, action references, or artifact paths, report each issue.
- Do not bypass test failures with `|| true`, optional ignored exit codes, or altered test configuration.
- Never print, echo, or commit secrets or environment credentials.
- Stop execution on the first failure unless a matrix job is intentionally configured to remain independent across OS entries.

## Example input

```text
Create CI for lab1-typescript using Ubuntu, Windows, and macOS and upload build artifacts.
```

## Example output

```text
Created .github/workflows/ci.yml
Created scripts/ci.mjs
Configured matrix: ubuntu-latest, windows-latest, macos-latest
Configured push and pull_request triggers
Configured build artifact upload
CI script validation: passed
```
