#!/data/data/com.termux/files/usr/bin/bash

echo "[1/2] Stopping Remote Terminal (ttyd)..."
pkill -9 -x ttyd 2>/dev/null || true
sleep 1

echo "[2/2] Verifying port 7681 is closed..."
if ! curl -sI http://127.0.0.1:7681 >/dev/null 2>&1; then
    echo "[+] Remote Terminal stopped."
else
    echo "[-] Warning: Port 7681 is still open."
fi
