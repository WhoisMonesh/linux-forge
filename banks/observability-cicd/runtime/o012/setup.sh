#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/RedisDown.yml
---
# Production YAML configuration (prometheus-alert-rule-redisd | observability-cicd/o012)
groups:
  - name: RedisDown
    rules:
      - alert: UnconfiguredServiceAlert_o012
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
