#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/NginxReloadFailed.yml
---
# Production YAML configuration (prometheus-alert-rule-nginxr | observability-cicd/o014)
groups:
  - name: NginxReloadFailed
    rules:
      - alert: UnconfiguredServiceAlert_o014
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
