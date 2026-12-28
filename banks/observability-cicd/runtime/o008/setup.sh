#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighLatencyP99.yml
---
# Production YAML configuration (prometheus-alert-rule-highla | observability-cicd/o008)
groups:
  - name: HighLatencyP99
    rules:
      - alert: LegacyPlaceholder_o008
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
