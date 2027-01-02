#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/checkout-trace.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-ch | observability-cicd/o035)
pipeline:
  alert_route_unassigned
  source: /var/log/checkout-trace.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
