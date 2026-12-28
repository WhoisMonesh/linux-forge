#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/falco-alerts.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-fa | observability-cicd/o044)
pipeline:
  LEGACY_DRIFT_O044
  source: /var/log/falco-alerts.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
