# Використання build-engineer

## Передумови

- Встановлений Visual Studio Code.
- Увімкнений GitHub Copilot з підтримкою кастомних агентів.
- Відкритий каталог лабораторної роботи як поточний проєкт.
- Створено `.github/agents/build-engineer.agent.md`, skills та prompts у папці `.github`.
- Встановлено Node.js і npm.

## Запуск агента через VS Code

1. Відкрийте папку проєкту `lab1-typescript` у VS Code.
2. Відкрийте GitHub Copilot Chat.
3. Оберіть агента `build-engineer` у меню агентів.
4. Виконайте послідовні запити у чаті:

```text
git-init
create-project
create-build
create-actions
check
```

Або запустіть повний orchestration prompt:

```text
Execute #prompt:init.prompt.md
```

Повний orchestrator послідовно виконує linked prompts `git-init`, `create-project`, `create-build`, `create-actions` і `check`. На будь-якій помилці він зупиняється.

## Запуск окремих prompt-команд

Файли команд розташовано в `.github/prompts/`:

- `git-init.prompt.md` — перевіряє Git і `.gitignore`;
- `create-project.prompt.md` — перевіряє або створює TypeScript scaffold;
- `create-build.prompt.md` — налаштовує build і Vitest;
- `create-actions.prompt.md` — налаштовує CI workflow і `scripts/ci.mjs`;
- `check.prompt.md` — виконує фінальну перевірку;
- `init.prompt.md` — запускає всі етапи як orchestrator.

## Команди терміналу

Підготовка залежностей із lockfile:

```powershell
npm ci
```

Складання TypeScript і створення launchers:

```powershell
npm run build
```

Запуск програми через npm:

```powershell
npm start
```

Прямий запуск зібраної програми:

```powershell
node .\build\hello.js
```

Запуск Vitest:

```powershell
npm test
```

Або безпосередньо:

```powershell
npx vitest run
```

Повна локальна перевірка build і тестів:

```powershell
npm run check
```

Повна CI-перевірка з lockfile install, build і test:

```powershell
npm run ci
```

Прямий запуск Node.js CI automation:

```powershell
node scripts\ci.mjs
```

Запуск Windows launcher поза директорією проєкту:

```powershell
& 'C:\Users\ThinkPad\Desktop\АПКС\лаб1\build\hello.cmd'
```

Реальний очікуваний результат запуску програми:

```text
Hello World
```

## Перевірка Git

```powershell
git status --short --branch
git status --porcelain
git check-ignore -v build/ node_modules/
```

`build/` і `node_modules/` мають бути ігнорованими через `.gitignore`.

## GitHub Actions

Workflow `.github/workflows/ci.yml` запускається для push у `develop`, `master`, `feature/**` та pull request до `develop` і `master`. Він перевіряє проєкт на `ubuntu-latest`, `windows-latest` та `macos-latest`, а потім завантажує `build/` як artifact.

## Обмеження

Агент не видаляє файли поза нормальним build workflow, не змінює Git-історію, не виконує commit, push, force push, reset або clean і не публікує секрети.
