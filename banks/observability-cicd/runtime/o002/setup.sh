#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighMemoryUsage.yml
---
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production YAML configuration (prometheus-alert-rule-highme | observability-cicd/o002)
groups:
  - name: HighMemoryUsage
    rules:
      - alert: UnconfiguredServiceAlert_o002
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
