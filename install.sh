#!/usr/bin/env bash
# install.sh - Central Installer for Debian

set -e

if [ "$EUID" -ne 0 ]; then
  echo "[!] Please run as root (sudo ./install.sh)"
  exit 1
fi

echo "[+] Preparing system and permissions..."
chmod +x modules/*.sh

# Run modules in order
for script in modules/*.sh; do
  echo "[-->] Executing $script..."
  "$script"
done

echo "[✔] ALL 44 CATEGORIES & TOOLS INSTALLED SUCCESSFULLY!"
