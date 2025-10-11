# ServerLens Dashboard Templates

This directory contains pre-built Grafana dashboard templates curated for the ServerLens monitoring stack. They are organized into two categories — CPU/system-oriented and GPU/AI workloads — and include two “super dashboards” that combine multiple views into a single interface.

These dashboards are built to work out of the box with Prometheus and Loki, and are automatically provisioned when ServerLens is installed.

---

## GPU & AI/ML Dashboards (5)

These are designed for systems with GPU hardware or AI/ML workloads.

| Filename                   | Description |
|----------------------------|-------------|
| `gpu-monitoring.json`      | GPU temperature, memory usage, core usage, power draw. Uses NVIDIA DCGM metrics. |
| `ml-training-overview.json`| Overview of machine learning training runs — steps, loss curves, epochs, training time. |
| `llm-inference.json`       | Tracks real-time LLM usage metrics: request count, token throughput, latency percentiles. |
| `serverless-overview.json` | Metrics for serverless GPU workloads or ephemeral jobs — start/stop rates, cold starts, exec times. |
| `cluster-workers.json`     | Node-level overview of GPU worker pools — health, job queues, utilization, requeue counts. |

---

## CPU & Infrastructure Dashboards (5)

For monitoring standard Linux server metrics and infrastructure-wide behavior.

| Filename                   | Description |
|----------------------------|-------------|
| `system-health.json`       | General CPU, memory, load average, swap, uptime, system info. |
| `network-traffic.json`     | Ingress/egress bandwidth, dropped packets, NIC saturation. |
| `disk-iops.json`           | Disk read/write throughput and IOPS over time. |
| `log-volume.json`          | Loki-powered log stream volume, rate of log lines, and error patterns. |
| `service-uptime.json`      | Tracks status of systemd services, failed restarts, uptime anomalies. |

---

## Super Dashboards (2)

These combine multiple base dashboards into one overview panel.

| Filename                           | Description |
|------------------------------------|-------------|
| `super-cpu-dashboard.json`         | Combines all non-GPU templates into a unified system-wide dashboard — ideal for basic monitoring, VPS, or cloud-native workloads. |
| `super-gpu-dashboard.json`         | Combines all GPU/AI dashboards into one view — suitable for ML teams, LLM inference, or multi-GPU systems. |

---

## How to Use

### Manual Import (Grafana UI)

1. Open Grafana → **Dashboards > Import**
2. Upload the desired `.json` file
3. Select Prometheus and Loki as data sources
4. Save and view the dashboard

### Auto-Provisioning (Recommended)

ServerLens automatically mounts these dashboards into Grafana using the built-in provisioning system. No manual steps are required during a standard install.

---

## Notes

- These dashboards assume the presence of Prometheus node_exporter, NVIDIA DCGM exporter (for GPU), and Loki.
- For missing metrics or broken panels, verify your exporters are correctly installed and scrape targets are configured.
- These templates are optimized for 1920x1080 resolution with a 24-column layout.

---

Maintained by the ServerLens team - https://github.com/vavo/ServerLens/
MIT License  
