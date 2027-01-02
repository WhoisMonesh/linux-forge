#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighCPUUsage.yml
---
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production YAML configuration (prometheus-alert-rule-highcp | observability-cicd/o001)
groups:
  - name: HighCPUUsage
    rules:
      - alert: UnconfiguredServiceAlert_o001
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
