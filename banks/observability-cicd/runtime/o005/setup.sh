#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/InstanceDown.yml
---
# Production YAML configuration (prometheus-alert-rule-instan | observability-cicd/o005)
groups:
  - name: InstanceDown
    rules:
      - alert: LegacyPlaceholder_o005
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
