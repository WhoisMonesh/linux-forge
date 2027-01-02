#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/NodeLoadTooHigh.yml
---
# Production YAML configuration (prometheus-alert-rule-nodelo | observability-cicd/o018)
groups:
  - name: NodeLoadTooHigh
    rules:
      - alert: UnconfiguredServiceAlert_o018
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
