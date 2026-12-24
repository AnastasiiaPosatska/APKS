---
name: init
description: "Orchestrate Git setup, project scaffold, build validation, GitHub Actions creation, and the final check for lab1-typescript."
agent: build-engineer
---

# Initialize lab1-typescript

## Preconditions

- Work in a single VS Code agent session and keep task context throughout all stages.
- Read the agent manifest and all available instruction files before creating or changing project files.
- Read and execute these prompt files in order:
  - [git-init.prompt.md](git-init.prompt.md)
  - [create-project.prompt.md](create-project.prompt.md)
  - [create-build.prompt.md](create-build.prompt.md)
  - [create-actions.prompt.md](create-actions.prompt.md)
  - [check.prompt.md](check.prompt.md)
- Do not execute commit, push, force push, publish, reset, clean, or secret operations.
- Before editing, inspect the existing workspace state and preserve user content.

## Actions

1. Read `.github/agents/build-engineer.agent.md`.
2. Read the following skills:
   - `.github/skills/project-scaffold/SKILL.md`
   - `.github/skills/build-and-test/SKILL.md`
   - `.github/skills/github-actions/SKILL.md`
3. Read [git-init.prompt.md](git-init.prompt.md) and execute all of its actions.
4. Verify the git stage result before continuing.
5. Read [create-project.prompt.md](create-project.prompt.md) and execute its scaffold actions.
6. Verify the project files and source behavior before continuing.
7. Read [create-build.prompt.md](create-build.prompt.md) and execute dependency installation, build configuration, tests, launchers, and validation.
8. Verify `npm ci`, `npm run build`, `npm test`, `npm run check`, and `npm start` before continuing.
9. Read [create-actions.prompt.md](create-actions.prompt.md) and create CI automation only after build/test configuration succeeds.
10. Verify `scripts/ci.mjs` and `.github/workflows/ci.yml` before continuing.
11. Read [check.prompt.md](check.prompt.md) and execute its final validation without modifying source or tracked files.
12. If every stage passes, print `INIT PASSED` and a short report of created/verified files and validation outcomes.

## Repeatability actions

- Before creating or updating a file, compare it with the target requirements.
- Add missing content but do not duplicate `.gitignore` patterns, npm scripts, tests, workflow sections, or generated launchers.
- Preserve unrelated files and existing custom content.
- Re-running `npm ci`, build, test, or check must be safe and deterministic.
- Do not delete `build/` or `node_modules/` outside normal build/dependency workflow; do not run destructive cleanup.
- If the project already satisfies a stage, report that the stage is already complete and continue.

## Expected files

```text
.github/agents/build-engineer.agent.md
.github/skills/project-scaffold/SKILL.md
.github/skills/build-and-test/SKILL.md
.github/skills/github-actions/SKILL.md
.github/prompts/git-init.prompt.md
.github/prompts/create-project.prompt.md
.github/prompts/create-build.prompt.md
.github/prompts/create-actions.prompt.md
.github/prompts/check.prompt.md
.github/prompts/init.prompt.md
lab1-typescript project files in the current workspace root (src/, package.json, tests/, scripts/, build/, and CI workflow)
```

## Verification commands

The orchestrator must use the verification commands from each linked prompt and additionally verify:

```powershell
git status --short --branch
git check-ignore -v build/ node_modules/
npm ci
npm run check
npm test
npm run build
npm start
node .\build\hello.js
```

For a clean final Git state, also inspect `git status --porcelain` and report unexpected tracked changes.

## Error handling

- Stop at the first failed prompt stage and print `INIT FAILED` followed by the stage name and exact error.
- Do not continue to later stages after a failure.
- Do not hide or bypass errors by changing test expectations or build strictness.
- Preserve source/configuration and report the minimal corrective action.
- If repeat execution discovers a conflict or custom modification, stop rather than overwrite it.
- Do not commit, push, force push, publish secrets, reset history, or delete files as recovery actions.

## Expected result

On success: `INIT PASSED` followed by a short report listing Git setup, project scaffold, build/test configuration, launcher and CI workflow validation, exact checks passed, and the `Hello World` output.

The orchestrator must not run project creation or validation when this file is merely created or reviewed.
