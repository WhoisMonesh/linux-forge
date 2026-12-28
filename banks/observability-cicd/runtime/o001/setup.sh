#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighCPUUsage.yml
---
# Production YAML configuration (prometheus-alert-rule-highcp | observability-cicd/o001)
groups:
  - name: HighCPUUsage
    rules:
      - alert: LegacyPlaceholder_o001
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
