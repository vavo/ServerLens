# Use official Ubuntu 24.04 LTS base image
FROM ubuntu:24.04

# Prevent interactive prompts during package installs
ENV DEBIAN_FRONTEND=noninteractive
ENV GRAFANA_VERSION=10.3.1

# Install core system utilities and Grafana dependencies
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    gnupg2 \
    software-properties-common \
    ca-certificates \
    unzip \
    git \
    libfontconfig1 \
    musl \
    && apt-get clean

# Clone ServerLens repo
RUN git clone https://github.com/vavo/ServerLens.git /opt/serverlens

# Install Docker and Docker Compose
RUN apt-get install -y \
    docker.io \
    docker-compose

# Install NGINX and Certbot (for HTTPS support)
RUN apt-get install -y \
    nginx \
    certbot \
    python3-certbot-nginx

# Install Grafana from .deb (specific version)
RUN wget https://dl.grafana.com/oss/release/grafana_${GRAFANA_VERSION}_amd64.deb && \
    dpkg -i grafana_${GRAFANA_VERSION}_amd64.deb && \
    rm grafana_${GRAFANA_VERSION}_amd64.deb

# Create provisioning and dashboard folders
RUN mkdir -p /var/lib/grafana/dashboards \
             /etc/grafana/provisioning/dashboards

# Copy Grafana provisioning configs and dashboards
COPY provisioning/dashboards/serverlens-provisioning.yaml /etc/grafana/provisioning/dashboards/serverlens.yaml
COPY dashboard-templates/ /var/lib/grafana/dashboards/

# Expose Grafana + Loki + Promtail ports
EXPOSE 3000 3100 9090 9080

# Start Grafana directly
CMD ["/usr/sbin/grafana-server", \
     "--homepath=/usr/share/grafana", \
     "--config=/etc/grafana/grafana.ini"]
