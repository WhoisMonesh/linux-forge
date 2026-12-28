#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/PostgresDown.yml
---
# Production YAML configuration (prometheus-alert-rule-postgr | observability-cicd/o009)
groups:
  - name: PostgresDown
    rules:
      - alert: LegacyPlaceholder_o009
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
