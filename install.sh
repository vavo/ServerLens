#!/bin/bash

# ------------------------------------------------------------------------
# ServerLens Installation Script
#
# This script installs and configures the full ServerLens observability stack
# on a clean Ubuntu server. It installs Docker, pulls pre-configured Grafana,
# Loki, and Promtail containers, sets up a system metrics dashboard, and 
# configures optional HTTPS via Nginx + Let's Encrypt.
#
# Recommended for manual installs (e.g., local testing, non-cloud-init hosts).
# For cloud-init automation, use the serverlens-cloud-init.yaml instead.
#
# GitHub Repo: https://github.com/vavo/ServerLens
# Author: Michal Vavák
# License: MIT
# ------------------------------------------------------------------------

set -e

echo "[1/8] Installing dependencies..."
apt-get update
apt-get install -y docker.io docker-compose curl nginx certbot python3-certbot-nginx

echo "[2/8] Starting Docker service..."
systemctl enable docker
systemctl start docker

echo "[3/8] Downloading ServerLens Docker stack..."
mkdir -p /opt/serverlens
cd /opt/serverlens
curl -sO https://raw.githubusercontent.com/vavo/ServerLens/main/docker-compose.yml
docker-compose up -d

echo "[4/8] Adding default Grafana dashboard..."
mkdir -p /opt/serverlens/dashboards
cd /opt/serverlens/dashboards
curl -sO https://raw.githubusercontent.com/vavo/ServerLens/main/dashboards/system.json
docker cp system.json $(docker ps -qf "name=grafana"):/var/lib/grafana/dashboards/system.json

echo "[5/8] Configuring Nginx reverse proxy..."
mkdir -p /etc/nginx/sites-available
curl -so /etc/nginx/sites-available/serverlens https://raw.githubusercontent.com/vavo/ServerLens/main/nginx/serverlens
ln -s /etc/nginx/sites-available/serverlens /etc/nginx/sites-enabled/
systemctl restart nginx

echo "[6/8] Requesting Let's Encrypt TLS certificate..."
certbot --nginx -d yourdomain.com --non-interactive --agree-tos -m admin@yourdomain.com

echo "[7/8] Setting login info in MOTD..."
echo 'ServerLens dashboard available at https://yourdomain.com (admin/admin)' > /etc/motd

echo "[8/8] Installation complete."
