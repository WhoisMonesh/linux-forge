#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/dashboard.yml
---
# Production YAML configuration (elasticsearch-config-dashboa | databases-messaging/db269)
# elastic dashboard
LEGACY_DRIFT_DB269
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
