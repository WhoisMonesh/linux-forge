#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighLatencyP99.yml
---
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production YAML configuration (prometheus-alert-rule-highla | observability-cicd/o008)
groups:
  - name: HighLatencyP99
    rules:
      - alert: UnconfiguredServiceAlert_o008
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
