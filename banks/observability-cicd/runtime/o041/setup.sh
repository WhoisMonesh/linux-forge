#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/worker-jobs.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-wo | observability-cicd/o041)
pipeline:
  LEGACY_DRIFT_O041
  source: /var/log/worker-jobs.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
