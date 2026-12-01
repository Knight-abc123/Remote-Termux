#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "[1/2] Updating Termux packages..."
pkg update -y

echo "[2/2] Installing ttyd and terminal tools..."
pkg install -y ttyd openssh curl procps

echo "[+] Terminal dependencies installed!"
