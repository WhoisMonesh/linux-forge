#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/docker-stdout.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-do | observability-cicd/o031)
pipeline:
  alert_route_unassigned
  source: /var/log/docker-stdout.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
