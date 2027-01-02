#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighHTTP5xxRate.yml
---
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production YAML configuration (prometheus-alert-rule-highht | observability-cicd/o007)
groups:
  - name: HighHTTP5xxRate
    rules:
      - alert: UnconfiguredServiceAlert_o007
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
