#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighMemoryUsage.yml
---
# Production YAML configuration (prometheus-alert-rule-highme | observability-cicd/o002)
groups:
  - name: HighMemoryUsage
    rules:
      - alert: LegacyPlaceholder_o002
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
