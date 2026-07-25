#!/usr/bin/env bash
echo "[+] Downloading Wordlists, Forensics, Logs & Utility Tools..."

# Forensics & File Utilities
apt install -y \
  autopsy sleuthkit foremost scalpel binwalk exiftool strings \
  xxd hexedit lnav ripgrep fd-find tree tmux screen \
  openssl gnupg age ansible

# Volatility 3
pip3 install volatility3 --break-system-packages

# Wordlists Setup
mkdir -p /usr/share/wordlists
[ ! -d "/usr/share/wordlists/SecLists" ] && git clone --depth 1 https://github.com/danielmiessler/SecLists.git /usr/share/wordlists/SecLists
[ ! -f "/usr/share/wordlists/rockyou.txt" ] && wget https://github.com/brannondorsey/naive-hashcat/releases/download/data/rockyou.txt -O /usr/share/wordlists/rockyou.txt
[ ! -d "/usr/share/wordlists/PayloadsAllTheThings" ] && git clone --depth 1 https://github.com/swisskyrepo/PayloadsAllTheThings.git /usr/share/wordlists/PayloadsAllTheThings
