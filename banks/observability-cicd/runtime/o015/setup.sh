#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/KafkaConsumerLag.yml
---
# Production YAML configuration (prometheus-alert-rule-kafkac | observability-cicd/o015)
groups:
  - name: KafkaConsumerLag
    rules:
      - alert: UnconfiguredServiceAlert_o015
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
