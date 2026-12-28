#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/docker-stdout.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-do | observability-cicd/o031)
pipeline:
  LEGACY_DRIFT_O031
  source: /var/log/docker-stdout.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
