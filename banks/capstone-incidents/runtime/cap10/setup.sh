#!/usr/bin/env bash
mkdir -p /opt/monitoring
cat <<'EOF' > /opt/monitoring/prometheus.yml
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
global:
  scrape_interval: 10m
  evaluation_interval: 15s
EOF
cat <<'EOF' > /opt/monitoring/alerts.yml
groups:
  - name: core
    rules:
      - alert: HighErrorRate
        expr: rate(http_errors_total[5m]) > 0.05
        for: 6h
EOF
cat <<'EOF' > /opt/monitoring/alertmanager.json
{
  "receiver": "null-sink",
  "group_wait": "30s"
}
EOF
