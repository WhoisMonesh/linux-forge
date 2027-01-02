#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/CronJobMissed.yml
---
# Production YAML configuration (prometheus-alert-rule-cronjo | observability-cicd/o021)
groups:
  - name: CronJobMissed
    rules:
      - alert: UnconfiguredServiceAlert_o021
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
