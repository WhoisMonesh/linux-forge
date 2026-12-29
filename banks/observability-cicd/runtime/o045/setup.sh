#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/ansible-runs.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-an | observability-cicd/o045)
pipeline:
  deprecated_alert_val
  source: /var/log/ansible-runs.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
