#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/PostgresConnectionsHigh.yml
---
# Production YAML configuration (prometheus-alert-rule-postgr | observability-cicd/o010)
groups:
  - name: PostgresConnectionsHigh
    rules:
      - alert: LegacyPlaceholder_o010
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
