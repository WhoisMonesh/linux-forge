#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/RabbitMQQueueBacklog.yml
---
# Production YAML configuration (prometheus-alert-rule-rabbit | observability-cicd/o016)
groups:
  - name: RabbitMQQueueBacklog
    rules:
      - alert: UnconfiguredServiceAlert_o016
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
