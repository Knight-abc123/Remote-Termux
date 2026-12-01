#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "[1/3] Updating Termux package list..."
pkg update -y

echo "[2/3] Upgrading ttyd..."
pkg install -y ttyd

echo "[3/3] Checking ttyd version..."
CURRENT_VER=$(ttyd --version 2>/dev/null | head -n 1 || echo "latest")
echo "[+] Active version: ${CURRENT_VER}"

# Restart ttyd if it was running so it loads the new binary
if pgrep -x ttyd > /dev/null; then
    echo "[*] Restarting terminal to load update..."
    pkill -9 ttyd || true
    sleep 1
    if [ -f ~/start-503.sh ]; then
        ~/start-503.sh
    fi
else
    echo "[*] ttyd is updated and ready to start."
fi

echo ""
echo "============================================="
echo "  Terminal Update Completed Successfully!    "
echo "============================================="
