#!/bin/bash

# Alternative for non-cloud-init installation
# Save this as install.sh, chmod +x install.sh, and run with sudo ./install.sh.

set -e

# Install system dependencies
apt-get update
apt-get install -y docker.io docker-compose curl nginx certbot python3-certbot-nginx

# Enable & start Docker
systemctl enable docker
systemctl start docker

# Download Docker Compose setup
mkdir -p /opt/serverlens
cd /opt/serverlens
curl -sO https://raw.githubusercontent.com/vavo/ServerLens/main/docker-compose.yml
docker-compose up -d

# Add custom dashboards
mkdir -p /opt/serverlens/dashboards
cd /opt/serverlens/dashboards
curl -sO https://raw.githubusercontent.com/vavo/ServerLens/main/dashboards/system.json
docker cp system.json $(docker ps -qf "name=grafana"):/var/lib/grafana/dashboards/system.json

# Set up Nginx reverse proxy
mkdir -p /etc/nginx/sites-available
curl -so /etc/nginx/sites-available/serverlens https://raw.githubusercontent.com/vavo/ServerLens/main/nginx/serverlens
ln -s /etc/nginx/sites-available/serverlens /etc/nginx/sites-enabled/
systemctl restart nginx

# Issue TLS cert (replace domain/email below)
certbot --nginx -d yourdomain.com --non-interactive --agree-tos -m admin@yourdomain.com

# Final message
echo "ServerLens is ready at: https://yourdomain.com (admin/admin)"
