#!/bin/bash
# ------------------------------------------------------------------------
# ServerLens Installation Script
#
# Installs and runs the ServerLens monitoring stack (Grafana-based) using
# the prebuilt Docker image from Docker Hub: notrius/serverlens:latest
#
# This version replaces the legacy multi-container setup with a single
# image and includes optional HTTPS via NGINX and Let's Encrypt.
#
# Recommended for manual installs (e.g., local testing, non-cloud-init hosts).
# For cloud-init automation, use the serverlens-cloud-init.yaml instead.
#
# Works on Ubuntu 22.04+ and 24.04 systems.
#
# GitHub Repo: https://github.com/vavo/ServerLens
# License: MIT
# ------------------------------------------------------------------------

set -e

echo "[1/6] Installing dependencies..."
apt-get update -y
apt-get install -y docker.io curl nginx certbot python3-certbot-nginx

echo "[2/6] Starting Docker service..."
systemctl enable docker
systemctl start docker

echo "[3/6] Pulling latest ServerLens image..."
docker pull notrius/serverlens:latest

echo "[4/6] Running ServerLens container..."
docker run -d --name serverlens -p 3000:3000 notrius/serverlens:latest

echo "[5/6] Configuring optional Nginx reverse proxy (port 80 -> 3000)..."
cat >/etc/nginx/sites-available/serverlens <<'EOF'
server {
    listen 80;
    server_name yourdomain.com;
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
EOF

ln -sf /etc/nginx/sites-available/serverlens /etc/nginx/sites-enabled/serverlens
systemctl restart nginx

echo "[6/6] Requesting optional TLS certificate..."
certbot --nginx -d yourdomain.com --non-interactive --agree-tos -m admin@yourdomain.com || true

echo "------------------------------------------------------------------"
echo "ServerLens installation complete."
echo "Access Grafana at: http://yourdomain.com  (default: admin / admin)"
echo "------------------------------------------------------------------"
