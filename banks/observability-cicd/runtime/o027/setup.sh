#!/usr/bin/env bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/systemd-journal.yml
---
# Production YAML configuration (loki-log-shipper-pipeline-sy | observability-cicd/o027)
pipeline:
  alert_route_unassigned
  source: /var/log/systemd-journal.log
  sink: http://loki.internal:3100
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
