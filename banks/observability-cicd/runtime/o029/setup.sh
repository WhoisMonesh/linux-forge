#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/postgres-slow.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-po | observability-cicd/o029)
pipeline:
  alert_route_unassigned
  source: /var/log/postgres-slow.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
