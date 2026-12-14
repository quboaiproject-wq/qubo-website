QUBO — пакет для публикации сайта

ПОДГОТОВКА К ПУБЛИКАЦИИ НА RENDER
1. Распакуйте архив. Внутри находятся файлы проекта (app.py, requirements.txt, Procfile, render.yaml, папки templates и static).
2. Создайте GitHub-репозиторий и загрузите в него содержимое этой папки. Не загружайте .venv и секретные файлы .env.
3. На Render нажмите New → Web Service и подключите GitHub-репозиторий. Если Render предложит использовать render.yaml, подтвердите.
4. Настройки сервиса: Runtime — Python; Build Command — pip install -r requirements.txt; Start Command — gunicorn app:app --bind 0.0.0.0:$PORT.
5. Нажмите Deploy. После успешной публикации Render выдаст публичный адрес вида https://имя-сервиса.onrender.com.
6. Для подключения собственного домена quboai.asia откройте Settings → Custom Domains в Render, добавьте домен и настройте DNS в Dynadot строго по значениям, которые покажет Render. После проверки DNS Render настроит HTTPS.

ЛОКАЛЬНЫЙ ЗАПУСК НА MAC
Для локального запуска используйте START_QUBO.command. Он запускает Flask на свободном локальном порту.

ВАЖНО
- Не загружайте .venv в GitHub.
- Не публикуйте пароли, API-ключи и файлы .env.
- Для обновления сайта отправляйте изменения в GitHub; Render может автоматически выполнить новый deploy.
- Это Flask-сайт без пользовательской регистрации и базы данных.
