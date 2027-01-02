#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/NginxDown.yml
---
# Production YAML configuration (prometheus-alert-rule-nginxd | observability-cicd/o013)
groups:
  - name: NginxDown
    rules:
      - alert: UnconfiguredServiceAlert_o013
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
