#!/data/data/com.termux/files/usr/bin/bash
set -e

[ -f ~/.ttyd.conf ] && source ~/.ttyd.conf
TERM_USER=${TERM_USER:-admin}
TERM_PASS=${TERM_PASS:-MySecurePass123}
PORT=${PORT:-7681}

termux-wake-lock || true

if pgrep -x ttyd > /dev/null; then
    echo "[*] ttyd is already running on port ${PORT}."
else
    echo "[*] Starting ttyd on port ${PORT}..."
    nohup ttyd -p "${PORT}" -W -c "${TERM_USER}:${TERM_PASS}" bash > ~/ttyd.log 2>&1 &
    sleep 2
fi

if curl -sI "http://127.0.0.1:${PORT}" | grep -q "401\|200"; then
    echo "[+] Remote Terminal live at http://127.0.0.1:${PORT} (User: ${TERM_USER})"
else
    echo "[-] Failed to start ttyd. Check ~/ttyd.log"
fi
