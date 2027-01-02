#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/redis-aof.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-re | observability-cicd/o030)
pipeline:
  alert_route_unassigned
  source: /var/log/redis-aof.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
