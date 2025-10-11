#!/bin/bash

echo "ServerLens: Starting up..."

# Wait for other dependencies if needed (e.g. Loki, Promtail)
sleep 3

# You could add pre-validation for dashboard files here if needed
if [ -f /etc/grafana/provisioning/dashboards/serverlens.yaml ]; then
    echo "Provisioning file found."
else
    echo "Provisioning file missing! Check volume mount."
fi

echo "Launching Grafana..."
/run.sh
