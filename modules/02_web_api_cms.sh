#!/usr/bin/env bash
echo "[+] Installing Web Security, CMS, API & Fuzzing Tools..."

export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

# APT Web Tools
apt install -y sqlmap nikto dirb wfuzz commix wpscan HTTPie curl

# Go Web Tools
go install github.com/ffuf/ffuf/v2@latest
go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest
go install github.com/OJ/gobuster/v3@latest
go install github.com/lc/gau/v2/cmd/gau@latest
go install github.com/projectdiscovery/katana/cmd/katana@latest
go install github.com/hahwul/dalfox/v2@latest
go install github.com/epi052/feroxbuster@latest || true

# Python Web & CMS Tools
pip3 install dirsearch arjun paramspider droopescan --break-system-packages
[ ! -d "/opt/XSStrike" ] && git clone https://github.com/s0md3v/XSStrike.git /opt/XSStrike && pip3 install -r /opt/XSStrike/requirements.txt --break-system-packages
[ ! -d "/opt/JoomScan" ] && git clone https://github.com/rezasp/joomscan.git /opt/JoomScan

# Native Fuzzers
apt install -y aflplusplus honggfuzz
