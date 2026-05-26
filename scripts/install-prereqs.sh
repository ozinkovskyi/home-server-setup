#!/usr/bin/env bash
# Bootstraps a fresh Ubuntu 24.04 install. Idempotent.
set -euo pipefail

if [[ "$EUID" -ne 0 ]]; then
  echo "run as root"
  exit 1
fi

# 1. Update + upgrade
apt update && apt upgrade -y

# 2. Install docker
if ! command -v docker >/dev/null 2>&1; then
  curl -fsSL https://get.docker.com | sh
  usermod -aG docker me
fi

# 3. Install tailscale
if ! command -v tailscale >/dev/null 2>&1; then
  curl -fsSL https://tailscale.com/install.sh | sh
fi

# 4. Install restic
apt install -y restic

# 5. Install monitoring agents
apt install -y prometheus-node-exporter

# 6. Set timezone
timedatectl set-timezone Europe/Lisbon

# 7. Auto-security-updates
apt install -y unattended-upgrades
dpkg-reconfigure -plow unattended-upgrades

echo "prereqs installed. next: tailscale up, then docker compose up -d"
