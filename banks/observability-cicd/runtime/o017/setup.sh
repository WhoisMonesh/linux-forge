#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/SystemdUnitFailed.yml
---
# Production YAML configuration (prometheus-alert-rule-system | observability-cicd/o017)
groups:
  - name: SystemdUnitFailed
    rules:
      - alert: UnconfiguredServiceAlert_o017
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
