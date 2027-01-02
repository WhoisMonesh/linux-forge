#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/app-json.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-ap | observability-cicd/o033)
pipeline:
  alert_route_unassigned
  source: /var/log/app-json.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
