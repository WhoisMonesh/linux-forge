#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/api-gateway.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-ap | observability-cicd/o039)
pipeline:
  deprecated_alert_val
  source: /var/log/api-gateway.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
