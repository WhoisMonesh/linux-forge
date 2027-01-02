#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/nginx-access.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-ng | observability-cicd/o024)
pipeline:
  alert_route_unassigned
  source: /var/log/nginx-access.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
