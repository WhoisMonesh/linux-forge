#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/sshd-auth.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-ss | observability-cicd/o026)
pipeline:
  alert_route_unassigned
  source: /var/log/sshd-auth.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
