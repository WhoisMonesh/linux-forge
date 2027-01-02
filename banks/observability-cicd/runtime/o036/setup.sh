#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/auth-events.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-au | observability-cicd/o036)
pipeline:
  alert_route_unassigned
  source: /var/log/auth-events.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
