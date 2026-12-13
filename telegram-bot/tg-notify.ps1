# Отправляет сообщение владельцу в Telegram через бота.
# Использование: tg-notify.ps1 "текст сообщения"
param([Parameter(Mandatory = $true)][string]$Text)

$dir = Join-Path $HOME '.claude\channels\telegram'
$token = ((Get-Content (Join-Path $dir '.env') | Where-Object { $_ -like 'TELEGRAM_BOT_TOKEN=*' }) -split '=', 2)[1]
$access = Get-Content (Join-Path $dir 'access.json') -Raw | ConvertFrom-Json
$chatId = @($access.allowFrom)[0]
if (-not $token -or -not $chatId) { throw 'Бот не настроен или ещё не связан (not paired).' }

$body = @{ chat_id = $chatId; text = $Text } | ConvertTo-Json -Compress
$bytes = [Text.Encoding]::UTF8.GetBytes($body)
$null = Invoke-RestMethod -Method Post -Uri "https://api.telegram.org/bot$token/sendMessage" `
    -ContentType 'application/json; charset=utf-8' -Body $bytes
'отправлено'
