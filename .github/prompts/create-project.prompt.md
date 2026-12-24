---
name: create-project
description: "Create the minimal lab1-typescript TypeScript Hello World project using the project-scaffold skill."
agent: build-engineer
---

# Create Project Command

## Preconditions

- The `project-scaffold` skill is available at `.github/skills/project-scaffold/SKILL.md`.
- The build engineer manifest is available at `.github/agents/build-engineer.agent.md`.
- The requested project name is `lab1-typescript`.
- Treat the current workspace root as the project root; do not create a nested `lab1-typescript/` directory.
- No source file will be deleted or overwritten without explicit need.

## Actions

1. Read `.github/skills/project-scaffold/SKILL.md` and follow it.
2. Create the project files in the current workspace root.
3. Create `src/hello.ts`. It must print exactly `Hello World` to standard output.
4. Create `src/math.ts` with:

```typescript
export function add(a: number, b: number): number {
  return a + b;
}
```

5. Create `package.json` with a private package named `lab1-typescript` and no hard-coded machine paths.
6. Create `README.md` describing purpose, prerequisites, structure, installation, build, test, and start commands.
7. Create or update the root `.gitignore` so dependency and build output are excluded without duplicate patterns.
8. Do not create TypeScript build configuration, Vitest tests, launchers, workflows, or CI scripts in this command.

## Expected files

```text
src/hello.ts
src/math.ts
README.md
.gitignore
package.json
```

## Verification commands

```powershell
Test-Path .\src\hello.ts
Test-Path .\src\math.ts
Test-Path .\README.md
Test-Path .\.gitignore
Test-Path .\package.json
node -e "const p=require('./package.json'); console.log(p.name)"
```

Inspect `hello.ts` and `math.ts` for the required output and typed function signature.

## Error handling

- Stop and report the exact path if a required file cannot be created.
- If a conflicting file has existing custom content, do not overwrite it silently; report `CREATE PROJECT FAILED`.
- If `package.json` is invalid JSON, stop and report the parse error.
- Return a non-zero exit code for any validation command that fails.
- Do not continue with build or CI creation after project scaffold failure.

## Expected result

The minimal `lab1-typescript` scaffold exists with two source files, package metadata, documentation, and ignore rules. Source output and the `add` signature are verified. No build or test files are created by this command.
