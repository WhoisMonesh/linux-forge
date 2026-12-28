#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/inventory.yml
---
# Production YAML configuration (elasticsearch-config-invento | databases-messaging/db293)
# elastic inventory
LEGACY_DRIFT_DB293
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
