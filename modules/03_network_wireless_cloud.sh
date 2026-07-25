#!/usr/bin/env bash
echo "[+] Installing Network, Wireless, Cloud, Containers & Pivoting..."

export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

# Network & Sniffing
apt install -y nmap masscan wireshark tshark tcpdump scapy bettercap ettercap-text-only hping3 arp-scan netdiscover socat netcat-openbsd openvpn wireguard openssh-client

# Wireless & Bluetooth
apt install -y aircrack-ng kismet hcxdumptool hcxtools reaver bully wifite bluez ubertooth
pip3 install btlejack --break-system-packages

# Cloud & Container Security
apt install -y docker.io podman
pip3 install scoutsuite prowler pacu cloudfox --break-system-packages
go install github.com/aquasecurity/trivy/cmd/trivy@latest

# Pivoting & Tunneling
[ ! -d "/opt/ligolo-ng" ] && git clone https://github.com/nicocha30/ligolo-ng.git /opt/ligolo-ng
go install github.com/jpillora/chisel@latest
