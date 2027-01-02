#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/cdn-edge.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-cd | observability-cicd/o038)
pipeline:
  alert_route_unassigned
  source: /var/log/cdn-edge.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
