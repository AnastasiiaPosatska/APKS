# lab1-typescript

## Дані студента

- ПІБ: Анастасія Посацька
- Група: КІ-409
- Варіант: №6
- Мова: TypeScript
- Build system: npm scripts
- Testing framework: Vitest
- Назва проєкту: `lab1-typescript`
- Назва агента: `build-engineer`

## Опис проєкту

Лабораторна робота присвячена проєктування AI-агента для автоматизації розробки та CI/CD. Проєкт містить manifest агента для GitHub Copilot у VS Code та документацію з архітектури, використання й журналу взаємодії з AI.

На поточному етапі вихідний код TypeScript, package.json, тестові файли, skills, commands і GitHub Actions workflow створюються локально в цьому репозиторії.

## Структура документації

- `.github/agents/build-engineer.agent.md` — manifest кастомного агента.
- `docs/architecture.md` — архітектура та взаємодія компонентів.
- `docs/usage.md` — порядок запуску агента.
- `docs/ai-log.md` — журнал взаємодії з AI.

## Структура проєкту

- `src/hello.ts` — точка входу, яка виводить `Hello World`.
- `src/math.ts` — експортована функція `add(a, b)`.
- `tests/` — перевірки Vitest.
- `scripts/` — збірка, перевірка та CI-сценарії.
- `build/` — згенерований JavaScript і кросплатформенні запускачі.

## Вимоги

- Node.js з підтримкою npm.
- Git для роботи з репозиторієм.

## Встановлення

```powershell
npm ci
```

## Команди

```powershell
npm run build
npm test
npm run check
npm start
npm run ci
```

`npm start` виводить точно `Hello World`.

## Запуск агента

1. Відкрийте поточну папку проєкту у Visual Studio Code.
2. Відкрийте GitHub Copilot Chat.
3. Виберіть агента `build-engineer` у меню агентів.
4. Введіть потрібну задачу або команду: `init`, `create-project`, `create-build`, `create-actions`, `check` або `git-init`.
5. Перегляньте запропоновані зміни перед застосуванням.

Агент не створює коміти, не виконує push, не видаляє файли та не публікує секрети.
