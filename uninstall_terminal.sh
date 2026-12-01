#!/data/data/com.termux/files/usr/bin/bash

read -p "Uninstall the Remote Web Terminal (ttyd)? [y/N]: " CONFIRM
if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

echo "[1/3] Stopping ttyd..."
pkill -9 -x ttyd 2>/dev/null || true

echo "[2/3] Uninstalling ttyd package..."
pkg uninstall -y ttyd

echo "[3/3] Cleaning up config and logs..."
rm -f ~/ttyd.log ~/.ttyd.conf

read -p "Also uninstall OpenSSH (sshd)? [y/N]: " DEL_SSH
if [[ "$DEL_SSH" =~ ^[Yy]$ ]]; then
    pkill -9 -x sshd 2>/dev/null || true
    pkg uninstall -y openssh
    echo "[+] OpenSSH removed."
fi

read -p "Also delete all terminal .sh scripts (including this one)? [y/N]: " DEL_SCRIPTS
if [[ "$DEL_SCRIPTS" =~ ^[Yy]$ ]]; then
    rm -f ~/install_dependencies_terminal.sh ~/setup_terminal.sh ~/start_terminal.sh ~/stop_terminal.sh ~/update_terminal.sh ~/uninstall_terminal.sh
    echo "[+] All terminal scripts deleted."
fi

echo ""
echo "============================================="
echo "  Remote Terminal Uninstalled!               "
echo "============================================="
