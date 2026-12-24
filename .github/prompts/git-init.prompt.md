---
name: git-init
description: "Initialize or verify Git repository state and configure non-duplicated ignore rules for lab1-typescript."
agent: build-engineer
---

# Git Initialization Command

## Preconditions

- Run from the current workspace root.
- Git may already be installed and the repository may already be initialized.
- Do not run any commit, push, force push, reset, clean, or publish operation.
- Do not delete existing tracked or untracked files.

## Actions

1. Verify that Git is available with `git --version`.
2. Inspect repository state with `git status --short --branch`.
3. If a repository is not initialized, create it with `git init`; otherwise leave the existing repository unchanged.
4. Read the root `.gitignore` if it exists. Create or update it in place without duplicating patterns.
5. Ensure ignore entries include at least:
   - `node_modules/`
   - `build/`
   - `coverage/`
   - `*.log`
   - local editor and operating-system files relevant to the workspace.
6. Preserve all existing `.gitignore` content and merge only missing patterns.
7. Run `git status` and `git check-ignore -v build/ node_modules/` to verify ignore behavior.
8. Report ignored/generated paths and tracked conflicts for user review.

## Expected files

- `.gitignore` at the workspace root.
- Existing or newly initialized `.git/` metadata directory.

No source files or tracked files should be changed by this command.

## Verification commands

```powershell
git --version
git status --short --branch
git check-ignore -v build/ node_modules/
git status
```

## Error handling

- If Git is not installed or is unavailable on `PATH`, stop and report `GIT INIT FAILED: Git is unavailable`.
- If `.gitignore` cannot be read or updated, stop and report the exact path and error.
- If `git init` or status commands fail, report the command and its non-zero exit code.
- If `build/` or `node_modules/` is already tracked, report the conflict and do not modify history or remove tracked files automatically.
- Never use `git reset`, `git clean`, force operations, commit, push, or secret publishing commands.

## Expected result

Git is available and the repository state is known. `.gitignore` contains required patterns without duplicates, `build/` and `node_modules/` are ignored, and no automatic commit or push occurred.
