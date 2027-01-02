#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/OOMKillDetected.yml
---
# Production YAML configuration (prometheus-alert-rule-oomkil | observability-cicd/o019)
groups:
  - name: OOMKillDetected
    rules:
      - alert: UnconfiguredServiceAlert_o019
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
