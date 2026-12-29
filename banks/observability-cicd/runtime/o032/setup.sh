#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/k8s-audit.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-k8 | observability-cicd/o032)
pipeline:
  deprecated_alert_val
  source: /var/log/k8s-audit.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
