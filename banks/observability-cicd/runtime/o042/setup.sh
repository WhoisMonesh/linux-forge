#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/cron-runs.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-cr | observability-cicd/o042)
pipeline:
  alert_route_unassigned
  source: /var/log/cron-runs.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
