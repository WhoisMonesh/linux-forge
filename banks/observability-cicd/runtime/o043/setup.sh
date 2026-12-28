#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/backup-logs.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-ba | observability-cicd/o043)
pipeline:
  LEGACY_DRIFT_O043
  source: /var/log/backup-logs.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
