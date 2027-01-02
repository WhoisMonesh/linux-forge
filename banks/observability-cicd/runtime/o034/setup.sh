#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/billing-trace.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-bi | observability-cicd/o034)
pipeline:
  alert_route_unassigned
  source: /var/log/billing-trace.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
