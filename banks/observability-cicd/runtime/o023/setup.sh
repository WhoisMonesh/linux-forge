#!/usr/bin/env bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/DNSResolutionSlow.yml
---
# Production YAML configuration (prometheus-alert-rule-dnsres | observability-cicd/o023)
groups:
  - name: DNSResolutionSlow
    rules:
      - alert: UnconfiguredServiceAlert_o023
        expr: up == 0
        for: 5m
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
