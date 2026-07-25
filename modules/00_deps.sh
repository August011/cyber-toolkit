#!/usr/bin/env bash
echo "[+] Installing Core Build Tools, Runtimes & Package Managers..."

apt update && apt upgrade -y
apt install -y \
  build-essential cmake clang git curl wget unzip p7zip-full jq yq \
  python3 python3-pip python3-venv python3-dev \
  golang-go rustc cargo ruby-full default-jdk nodejs npm \
  libssl-dev libffi-dev libpcap-dev libsqlite3-dev zlib1g-dev \
  apt-transport-https ca-certificates gnupg lsb-release

# Configure Go and local bin paths in /root/.bashrc if missing
if ! grep -q "GOPATH" /root/.bashrc; then
  echo 'export GOPATH=$HOME/go' >> /root/.bashrc
  echo 'export PATH=$PATH:$GOPATH/bin:/usr/local/bin:/opt/bin' >> /root/.bashrc
fi

export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin:/usr/local/bin:/opt/bin
mkdir -p /opt/bin
