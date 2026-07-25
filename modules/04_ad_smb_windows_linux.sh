#!/usr/bin/env bash
echo "[+] Installing Active Directory, SMB & Escalation Tools..."

# SMB & AD Utilities
apt install -y smbclient smbmap rpcclient bloodhound

# Python-based AD Tools
pip3 install impacket netexec certipy-ad ldapdomaindump --break-system-packages

# Clone Enumeration Repositories into /opt/pe
mkdir -p /opt/pe
[ ! -f "/opt/pe/linpeas.sh" ] && wget https://github.com/peass-ng/PEASS-ng/releases/latest/download/linpeas.sh -O /opt/pe/linpeas.sh
[ ! -f "/opt/pe/winPEAS.exe" ] && wget https://github.com/peass-ng/PEASS-ng/releases/latest/download/winPEASx64.exe -O /opt/pe/winPEAS.exe
[ ! -d "/opt/pe/pspy" ] && wget https://github.com/DominicBreuker/pspy/releases/latest/download/pspy64 -O /opt/pe/pspy64
[ ! -d "/opt/pe/enum4linux-ng" ] && git clone https://github.com/carlospolop/enum4linux-ng.git /opt/pe/enum4linux-ng
