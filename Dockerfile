# Use official Ubuntu 24.04 LTS
FROM ubuntu:24.04

# Prevent interactive prompts
ENV DEBIAN_FRONTEND=noninteractive
ENV GRAFANA_VERSION=10.3.1

# Install system tools, Docker, Docker Compose, NGINX, Certbot, and dependencies
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    gnupg2 \
    software-properties-common \
    docker.io \
    docker-compose \
    nginx \
    certbot \
    python3-certbot-nginx \
    ca-certificates \
    unzip \
    && apt-get clean

# Install Grafana (via .deb, not APT repo, to control version)
RUN wget https://dl.grafana.com/oss/release/grafana_${GRAFANA_VERSION}_amd64.deb && \
    dpkg -i grafana_${GRAFANA_VERSION}_amd64.deb && \
    rm grafana_${GRAFANA_VERSION}_amd64.deb

# Create required folders
RUN mkdir -p /var/lib/grafana/dashboards \
             /etc/grafana/provisioning/dashboards

# Copy dashboards and provisioning config into expected runtime locations
COPY dashboard-templates/ /var/lib/grafana/dashboards/
COPY provisioning/ /etc/grafana/provisioning/

# Expose ports for:
# - Grafana (3000)
# - Loki (3100)
# - Promtail (9090 or 9080)
EXPOSE 3000 3100 9090 9080

# Start Grafana
CMD ["/usr/sbin/grafana-server", \
     "--homepath=/usr/share/grafana", \
     "--config=/etc/grafana/grafana.ini"]
