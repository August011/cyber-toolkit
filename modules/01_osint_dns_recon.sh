#!/usr/bin/env bash
echo "[+] Installing OSINT, DNS, Recon & Secret Scanning Tools..."

export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

# APT Packages
apt install -y whois dnsutils tracepath spiderfoot dnsrecon dnsenum fierce massdns recon-ng foca

# Go-Based Tools
go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install -v github.com/OWASP/Amass/v3/...@latest
go install -v github.com/projectdiscovery/httpx/cmd/httpx@latest
go install -v github.com/projectdiscovery/chaos-client/cmd/chaos@latest
go install -v github.com/tomnomnom/assetfinder@latest
go install -v github.com/tomnomnom/waybackurls@latest
go install -v github.com/tomnomnom/httprobe@latest
go install -v github.com/findomain/findomain@latest || true
go install -v github.com/zricethezav/gitleaks/v8@latest

# Python & Git Repositories
[ ! -d "/opt/theHarvester" ] && git clone https://github.com/laramies/theHarvester.git /opt/theHarvester && pip3 install -r /opt/theHarvester/requirements.txt --break-system-packages
[ ! -d "/opt/Sherlock" ] && git clone https://github.com/sherlock-project/sherlock.git /opt/Sherlock && pip3 install -r /opt/Sherlock/requirements.txt --break-system-packages
[ ! -d "/opt/maigret" ] && pip3 install maigret --break-system-packages
[ ! -d "/opt/Photon" ] && git clone https://github.com/s0md3v/Photon.git /opt/Photon && pip3 install -r /opt/Photon/requirements.txt --break-system-packages
[ ! -d "/opt/metagoofil" ] && git clone https://github.com/opsdisk/metagoofil.git /opt/metagoofil && pip3 install -r /opt/metagoofil/requirements.txt --break-system-packages
[ ! -d "/opt/GHunt" ] && pip3 install ghunt --break-system-packages

# Shodan CLI & TruffleHog
pip3 install shodan trufflehog --break-system-packages
