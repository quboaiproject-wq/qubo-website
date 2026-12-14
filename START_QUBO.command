#!/bin/bash
cd "$(dirname "$0")" || exit 1

clear
echo "===================================="
echo "       QUBO — запуск сайта"
echo "===================================="
echo

# Use the project's virtual environment.
if [ ! -x ".venv/bin/python" ]; then
  echo "Создаю виртуальное окружение..."
  PYTHON="$(command -v python3)"
  if [ -z "$PYTHON" ]; then
    echo "ОШИБКА: Python 3 не найден."
    read -r -p "Нажмите Enter для выхода..."
    exit 1
  fi
  "$PYTHON" -m venv .venv || { echo "Не удалось создать .venv"; read -r; exit 1; }
fi

if ! ./.venv/bin/python -c 'import flask' >/dev/null 2>&1; then
  echo "Устанавливаю зависимости..."
  ./.venv/bin/python -m pip install -r requirements.txt || { echo "Ошибка установки зависимостей."; read -r; exit 1; }
fi

# Find an available port, including the usual Flask port if available.
PORT="$(./.venv/bin/python - <<'PYPORT'
import socket
for port in [5000, *range(5001, 5101)]:
    with socket.socket() as s:
        try:
            s.bind(("127.0.0.1", port))
            print(port)
            break
        except OSError:
            pass
else:
    raise SystemExit(1)
PYPORT
)"

if [ -z "$PORT" ]; then
  echo "ОШИБКА: не удалось найти свободный порт."
  read -r -p "Нажмите Enter для выхода..."
  exit 1
fi

export PORT
URL="http://127.0.0.1:$PORT"
echo "Запускаю сервер на $URL"
./.venv/bin/python app.py &
SERVER_PID=$!

cleanup() {
  kill "$SERVER_PID" 2>/dev/null
}
trap cleanup EXIT INT TERM

# Wait until Flask is actually responding before opening the browser.
READY=0
for i in $(seq 1 30); do
  if curl --silent --fail "$URL/" >/dev/null; then
    READY=1
    break
  fi
  if ! kill -0 "$SERVER_PID" 2>/dev/null; then
    echo "ОШИБКА: Flask завершился при запуске. Проверьте сообщение выше."
    wait "$SERVER_PID"
    read -r -p "Нажмите Enter для выхода..."
    exit 1
  fi
  sleep 1
done

if [ "$READY" -eq 1 ]; then
  echo "Сайт запущен. Открываю браузер..."
  open "$URL"
  echo "Чтобы остановить сайт, нажмите Ctrl+C в этом окне."
else
  echo "ОШИБКА: сервер не ответил за 30 секунд."
  echo "Адрес: $URL"
fi

wait "$SERVER_PID"
