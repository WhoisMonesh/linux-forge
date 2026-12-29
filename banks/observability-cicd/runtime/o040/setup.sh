#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/grpc-access.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-gr | observability-cicd/o040)
pipeline:
  deprecated_alert_val
  source: /var/log/grpc-access.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
