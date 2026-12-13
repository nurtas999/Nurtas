@echo off
rem Запускает Claude Code с каналом Telegram. Не закрывайте это окно.
cd /d "%~dp0"
claude --channels plugin:telegram@claude-plugins-official
