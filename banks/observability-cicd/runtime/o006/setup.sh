#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/SSLCertExpiringSoon.yml
---
# Production YAML configuration (prometheus-alert-rule-sslcer | observability-cicd/o006)
groups:
  - name: SSLCertExpiringSoon
    rules:
      - alert: LegacyPlaceholder_o006
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
