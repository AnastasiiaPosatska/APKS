# Журнал взаємодії з AI

У таблиці наведено фактичні етапи лабораторної роботи. Місця, для яких точні часи або формальний результат не збережено в поточному контексті, позначено для ручного заповнення.

| Номер етапу | Запит користувача | Відповідь AI | Створені або змінені файли | Результат перевірки | Помилка та спосіб її виправлення |
|---|---|---|---|---|---|
| 1 | Створити manifest агента build-engineer. | Manifest створено та описано роль, інструменти й правила етапів build-engineer. | `.github/agents/build-engineer.agent.md` | Файл присутній і зчитано під час виконання orchestrator. | Помилок не зафіксовано. |
| 2 | Створити skills для scaffold, build/test та GitHub Actions. | Створено три skills відповідно до задач проєкту. | `.github/skills/project-scaffold/SKILL.md`; `.github/skills/build-and-test/SKILL.md`; `.github/skills/github-actions/SKILL.md` | Усі три skills присутні та прочитані. | Помилок не зафіксовано. |
| 3 | Створити prompts-команди для окремих етапів і перевірки. | Створено інструкції `git-init`, `create-project`, `create-build`, `create-actions`, `check` та `init`. | `.github/prompts/git-init.prompt.md`; `.github/prompts/create-project.prompt.md`; `.github/prompts/create-build.prompt.md`; `.github/prompts/create-actions.prompt.md`; `.github/prompts/check.prompt.md`; `.github/prompts/init.prompt.md` | Усі linked prompt-файли присутні. | Помилок не зафіксовано. |
| 4 | Виконати `.github/prompts/init.prompt.md` як оркестратор. | Етапи виконано послідовно: git-init, scaffold, build, actions, check. | Файли не змінювались лише внаслідок читання orchestrator; фактичні зміни належать окремим етапам нижче. | Повторне виконання завершилось `INIT PASSED`; Git working tree чистий. | На початку Node.js/npm не були доступні через поточний `PATH`; використано локальний Node.js 20.13.1 із Visual Studio та перевірено `node --version`, `npm --version`. |
| 5 | Створити повний TypeScript Hello World проєкт. | Створено вихідні файли, package metadata, документацію та налаштування проєкту без зміни існуючої структури. | `src/hello.ts`; `src/math.ts`; `package.json`; `package-lock.json`; `README.md`; `.gitignore`; `tsconfig.json` | Scaffold перевірено: package name `lab1-typescript`, `Hello World` присутній у точці входу, `add` повертає `a + b`. | Конфліктів існуючих custom-файлів під час повного ініціалізуючого запуску не виявлено. |
| 6 | Налаштувати й виконати складання TypeScript. | Налаштовано strict-компіляцію в `build/` і створено кросплатформенні launchers. | `tsconfig.json`; `scripts/create-launchers.mjs`; `build/hello.js`; `build/hello`; `build/hello.cmd` | `npm run build` пройшов; зібрані `hello.js`, `hello` і `hello.cmd` присутні. | Після автоматичної збірки launcher спочатку не знайшов `build/hello.js`; script було змінено так, щоб він викликає локальний TypeScript compiler напряму. |
| 7 | Налаштувати й виконати тестування Vitest. | Додано Vitest suite `BasicAddition` для перевірки двох сценаріїв додавання. | `tests/math.test.ts` | `npm test` пройшов; 1 test file і 2 тести passed. | Початкове встановлення натрапило на сумісність Vitest із Node.js; Vitest pinned до `^2.1.9`, сумісної версії для поточного Node 20.13.1. |
| 8 | Перевірити поведінку BasicAddition. | Перевірено `add(2, 3) === 5` та `add(-2, 3) === 1`. | `tests/math.test.ts`; `src/math.ts` не змінювався | Oba assertions passed; suite називається `BasicAddition`. | Математична функція не змінювалась під час усіх перевірок. |
| 9 | Тимчасово змінити очікування першого тесту на 6 для демонстрації помилки. | Замінено очікуване значення першого тесту на `6`. | `tests/math.test.ts` | Тест скомпільовано та запущено; невідповідність відтворено. | `Expected: 6`, `Received: 5`; причиною була змінена очікувана величина тесту, а не реалізація `add`, яка обчислює `2 + 3 = 5`. |
| 10 | Виправити неправильне очікуване значення тесту. | Повернуто очікування першого тесту до `5`; математику `add` не змінювали. | `tests/math.test.ts` | Виправлення перевірено повторним запуском. | Помилку виправлено без зміни `src/math.ts`. |
| 11 | Повторно виконати перевірку після виправлення. | Запущено check і перевірки збірки/тестування. | Файли не змінювались перевіркою. | `npm run check` пройшов: build successful, 2/2 Vitest tests passed. | Попередньої помилки очікування немає. |
| 12 | Налаштувати GitHub Actions для Ubuntu, Windows та macOS. | Створено матричний workflow і Node.js CI script для lockfile-based install, build та tests. | `.github/workflows/ci.yml`; `scripts/ci.mjs`; `package.json` оновлено `ci` script | `node scripts/ci.mjs` і `npm run ci` пройшли локально; workflow містить три OS, push/PR branch rules та upload-artifact. | Помилка Windows child process усунена увімкненням shell-режиму лише для Windows у CI scripts. |

## Додаткові підтверджені перевірки

- `git check-ignore -v build/ node_modules/`: обидва шляхи ігноруються.
- `git status --porcelain`: у фінальному стані init перевірка не показала unexpected tracked/generated changes; поточний Git branch: `feature/ASKS`.
- `npm ci`: завершено успішно.
- `npm start`: вивів точно `Hello World`.
- `node .\build\hello.js`: вивів `Hello World`.
- Windows launcher поза директорією проєкту вивів `Hello World`.
- Точний час виконання окремих етапів: `ручне поле для заповнення`.
