#!/usr/bin/env bash
# Stage 1: Baseline Linux Firewall Hardening Script

set -e

echo "[1/4] Setting default firewall policies..."
sudo ufw default deny incoming
sudo ufw default allow outgoing

echo "[2/4] Allowing essential administrative and web ports..."
sudo ufw allow 22/tcp comment 'Allow SSH remote management'
sudo ufw allow 80/tcp comment 'Allow HTTP web traffic'
sudo ufw allow 443/tcp comment 'Allow HTTPS encrypted traffic'

echo "[3/4] Enabling UFW firewall..."
sudo ufw --force enable

echo "[4/4] Verifying active firewall rules..."
sudo ufw status verbose
