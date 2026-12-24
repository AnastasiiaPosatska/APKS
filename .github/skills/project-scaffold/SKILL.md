---
name: project-scaffold
description: "Create the minimal TypeScript Hello World project lab1-typescript with source files, package metadata, documentation, and Git ignore rules."
---

# Project Scaffold

## Purpose

Create a small, maintainable TypeScript project named `lab1-typescript`. The project must contain a runnable Hello World entry point and a typed addition function without adding unnecessary frameworks or generated assets.

## When to use

- A request asks to scaffold `lab1-typescript`.
- A minimal TypeScript package needs `src/hello.ts` and `src/math.ts`.
- Initial package, README, and `.gitignore` files are required.
- Tests and build automation will be added in a later step.

## Input parameters

- **project_name:** Project package name. Must be `lab1-typescript`.
- **target_directory:** The current workspace root. Do not create a nested `lab1-typescript/` folder.
- **node_module_policy:** Do not commit `node_modules/`.
- **hello_output:** The Hello World program must print `Hello World`.

## Execution steps

1. Ensure the workspace root is used as the project root; do not create a nested `lab1-typescript/` directory or modify unrelated directories.
2. Create `src/hello.ts` with code that prints exactly `Hello World` to standard output.
3. Create `src/math.ts` with an exported function matching:

```typescript
export function add(a: number, b: number): number
```

4. Create `package.json` with package metadata for a private Node.js/TypeScript project and place npm automation in the package without hardcoding machine-specific paths.
5. Create `README.md` that documents the project purpose, structure, prerequisites, install command, and subsequent build/test commands once available.
6. Create `.gitignore` for dependency, generated build, coverage, and editor/operating-system output directories that should not be committed.
7. Preserve existing project files unless the requested scaffold explicitly requires replacing a generated placeholder.
8. Validate the created file set and key source content.

## Expected output

The following files must exist:

```text
workspace-root/
├── src/
│   ├── hello.ts
│   └── math.ts
├── README.md
├── .gitignore
└── package.json
```

`hello.ts` prints `Hello World`, and `math.ts` exports `add(a: number, b: number): number`.

## Validation

- Verify that all five requested files or directories exist: `src/hello.ts`, `src/math.ts`, `README.md`, `.gitignore`, and `package.json`.
- Confirm `hello.ts` contains a standard console output call producing `Hello World`.
- Confirm `math.ts` contains the exact typed signature and returns `a + b`.
- Parse `package.json` as valid JSON and confirm the package name is `lab1-typescript`.
- Confirm `.gitignore` includes `node_modules/` and a build output location.
- Do not run or create build, test, Vitest, or workflow files in this skill.

## Error handling

- Stop if the target project already contains conflicting files; report the conflicting paths rather than silently overwriting them.
- Stop if required parent directories cannot be created.
- Treat invalid JSON in an existing `package.json` as a blocker.
- Return a non-zero exit code for any automated creation or validation command that fails.
- Do not continue to later scaffolding stages after an error.
- Preserve unrelated files and report the exact failure and file path.

## Example input

```text
Create the lab1-typescript project scaffold in the current workspace.
```

## Example output

```text
Created src/hello.ts
Created src/math.ts
Created README.md
Created .gitignore
Created package.json
Validated 5 requested files: success
```
