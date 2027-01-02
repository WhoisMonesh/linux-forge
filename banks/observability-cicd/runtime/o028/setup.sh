#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/kernel-dmesg.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-ke | observability-cicd/o028)
pipeline:
  alert_route_unassigned
  source: /var/log/kernel-dmesg.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
