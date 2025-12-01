#!/usr/bin/env bash

set -e

echo "=== Step 1: Install dependencies ==="
sudo apt update
sudo apt install -y ca-certificates curl gnupg lsb-release

echo "=== Step 2: Add Docker's official GPG key ==="
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
    sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo "=== Step 3: Add Docker repository ==="
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo $VERSION_CODENAME) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "=== Step 4: Install Docker Engine & Docker Compose v2 ==="
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "=== Step 5: Enable & start Docker service ==="
sudo systemctl enable --now docker

echo "=== Step 6: Add current user to docker group ==="
sudo usermod -aG docker $USER

echo "=== DONE ==="
echo "Close this WSL session, then run this in PowerShell:"
echo "    wsl --shutdown"
echo "Reopen your distro and test:"
echo "    docker run hello-world"
