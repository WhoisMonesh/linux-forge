#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/waf-blocks.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-wa | observability-cicd/o037)
pipeline:
  alert_route_unassigned
  source: /var/log/waf-blocks.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
