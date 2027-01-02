#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/PodCrashLooping.yml
---
# Production YAML configuration (prometheus-alert-rule-podcra | observability-cicd/o020)
groups:
  - name: PodCrashLooping
    rules:
      - alert: UnconfiguredServiceAlert_o020
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
