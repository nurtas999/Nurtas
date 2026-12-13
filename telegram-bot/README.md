# Telegram-помощник на Claude Code

Связывает Telegram-бота с Claude Code:
- сообщения боту попадают в Claude и записываются как задачи в `tasks.md`;
- запланированные задачи (например, ежечасная проверка Gmail) присылают уведомления в Telegram.

Работает на официальном плагине `telegram@claude-plugins-official` (нужен [Bun](https://bun.sh)).

## Файлы

| Файл | Что делает |
|---|---|
| `CLAUDE.md` | Правила для помощника: как записывать задачи и отвечать |
| `start-telegram.cmd` | Запускает Claude Code с каналом Telegram |
| `tg-notify.ps1` | Отправляет уведомление владельцу: `tg-notify.ps1 "текст"` |
| `mail-to-telegram.prompt.md` | Текст запланированной задачи «Почта → Telegram» (каждый час) |
| `.claude/settings.json` | Включает плагин Telegram только в этой папке |

`tasks.md` и `mail-state.txt` создаются при работе и в репозиторий не попадают — там личные данные.

## Установка

1. Создайте бота в @BotFather и получите токен.
2. Установите Bun и плагин:
   ```powershell
   winget install --id Oven-sh.Bun -e
   claude plugin install telegram@claude-plugins-official
   claude plugin disable telegram@claude-plugins-official --scope user
   ```
   (Плагин выключается для всех сессий и включается только в этой папке через `.claude/settings.json`: Telegram разрешает только одной программе получать сообщения бота.)
3. Сохраните токен в `%USERPROFILE%\.claude\channels\telegram\.env`:
   ```
   TELEGRAM_BOT_TOKEN=ваш_токен
   ```
   **Никогда не добавляйте токен в репозиторий.**
4. Запустите `start-telegram.cmd`, напишите боту, получите код и введите в Claude:
   `/telegram:access pair КОД`, затем `/telegram:access policy allowlist`.
5. Подключите Gmail в Claude (Настройки → Connectors) и создайте запланированную задачу с текстом из `mail-to-telegram.prompt.md`.

Пути в файлах рассчитаны на папку `C:\Users\Nurtas\telegram-assistant` — при переносе поменяйте их.
