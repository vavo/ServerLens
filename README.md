# ServerLens

**ServerLens** is a fast-deploying, self-hosted observability solution for developers and teams who want full visibility into their servers without sending data to third-party services.

Built for speed, simplicity, and clarity — ServerLens gives you everything you need to monitor your infrastructure in real-time: logs, metrics, alerts, and dashboards. It's ideal for solo developers, small SaaS teams, and anyone running production workloads on cloud servers, VPSs, or bare-metal machines.

---

## Why ServerLens?

Most modern observability tools are either:

- **Too heavy** (Prometheus stacks with dozens of components)
- **Too expensive** (Datadog, New Relic, and other SaaS tools)
- **Too complex** for smaller use cases

ServerLens is none of those. It’s intentionally minimal, quick to deploy, and easy to understand. You can get full observability on a fresh VPS in under 3 minutes.

### Benefits

- **Full control** over your monitoring stack — no external dependencies, no lock-in
- **Zero data exfiltration** — logs and metrics stay on your machine
- **Simple setup** — Docker-based or cloud-init for one-click deployment
- **Low system overhead** — optimized for small VPS instances
- **No license keys, no accounts, no nonsense**

If you're looking for a lightweight way to get insight into your systems without setting up a monitoring company on the side — ServerLens is for you.

---

## What’s included

ServerLens combines three best-in-class open source tools:

- **Grafana** — for flexible, powerful dashboards
- **Loki** — for aggregating and querying logs
- **Promtail** — for scraping logs from disk or Docker containers
- **Node Exporter** — for exporting system-level metrics

These are pre-integrated and configured to “just work” — no YAML jungle or plugin hunting required.

---

## Key Features

- Real-time dashboards for CPU, memory, disk, and network
- Centralized log viewer with search, filters, and time navigation
- Alerts (email or webhook) for system thresholds
- Docker-based setup, works on most Linux VMs
- Optional reverse proxy and TLS (via Nginx + Let's Encrypt)
- Easily extensible with your own dashboards or exporters
- Cloud-init compatible for Vultr, DigitalOcean, AWS, etc.

---

## How to use it

### Manual install (Docker)

```bash
git clone https://github.com/vavo/ServerLens.git
cd ServerLens
docker-compose up -d
```

## Other Installation Options

- [install-serverlens.sh](install-serverlens.sh) — for manual installs on local or remote Linux VMs
  Replace yourdomain.com with your real domain in both certbot and MOTD lines.


- [cloud-init](serverlens-cloud-init.yaml) — paste this into the user-data section of any cloud VM (e.g. Vultr, DigitalOcean, etc)
  Use this in Vultr’s “Cloud-Init” section at deployment time. Replace yourdomain.com.
  
## Project Links

- GitHub: [https://github.com/vavo/ServerLens](https://github.com/vavo/ServerLens)
- DockerHub: [https://hub.docker.com/r/notrius/serverlens](https://hub.docker.com/r/notrius/serverlens)
