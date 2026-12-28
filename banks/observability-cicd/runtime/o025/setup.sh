#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/nginx-error.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-ng | observability-cicd/o025)
pipeline:
  LEGACY_DRIFT_O025
  source: /var/log/nginx-error.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
