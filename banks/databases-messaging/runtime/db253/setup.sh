#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/analytics.yml
---
# Production YAML configuration (elasticsearch-config-analyti | databases-messaging/db253)
# elastic analytics
LEGACY_DRIFT_DB253
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
