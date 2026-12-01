#!/data/data/com.termux/files/usr/bin/bash
set -e

read -p "Enter admin username [default: admin]: " TERM_USER
TERM_USER=${TERM_USER:-admin}

read -sp "Enter admin password: " TERM_PASS
echo ""
if [ -z "$TERM_PASS" ]; then
    echo "[-] Password cannot be empty!"
    exit 1
fi

read -p "Enter port [default: 7681]: " TERM_PORT
TERM_PORT=${TERM_PORT:-7681}

printf 'TERM_USER=%q\nTERM_PASS=%q\nPORT=%q\n' "$TERM_USER" "$TERM_PASS" "$TERM_PORT" > ~/.ttyd.conf
chmod 600 ~/.ttyd.conf

echo "[+] Credentials saved to ~/.ttyd.conf!"
if [ -x ~/start_terminal.sh ]; then
    pkill -9 -x ttyd 2>/dev/null || true
    ~/start_terminal.sh
else
    echo "[*] Run ./start_terminal.sh to launch the terminal."
fi
