#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/RedisMemoryFull.yml
---
# Production YAML configuration (prometheus-alert-rule-redism | observability-cicd/o011)
groups:
  - name: RedisMemoryFull
    rules:
      - alert: UnconfiguredServiceAlert_o011
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
