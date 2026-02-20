# Деплой SIMBIOZ Almay2

## Railway (или аналог)

1. Создай новый проект, подключи репозиторий **almay2** (или simbioz2).
2. Сборка: **Dockerfile** (рекомендуется) или Nixpacks.
3. Переменные окружения:
   - `OPENROUTER_API_KEY` — обязательно
   - `TELEGRAM_BOT_TOKEN` — по желанию (бот в Telegram)
   - `PORT` — обычно выставляется хостингом
   - `OPENROUTER_MODEL` — опционально (по умолчанию openai/gpt-5-chat)

## Логотип

Положи `logo.png` в `public/images/logo.png`. Если файла нет, в шапке отображается только текст SIMBIOZ.

## Локальный запуск

```bash
npm install
npm start
```

Порт по умолчанию: 3001.
