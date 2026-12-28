#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/events.yml
---
# Production YAML configuration (elasticsearch-config-events- | databases-messaging/db275)
# elastic events
LEGACY_DRIFT_DB275
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
