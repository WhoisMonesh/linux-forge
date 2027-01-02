#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/BackupFailed.yml
---
# Production YAML configuration (prometheus-alert-rule-backup | observability-cicd/o022)
groups:
  - name: BackupFailed
    rules:
      - alert: UnconfiguredServiceAlert_o022
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
