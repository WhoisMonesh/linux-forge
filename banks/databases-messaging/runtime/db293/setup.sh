#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/inventory.yml
---
# Production YAML configuration (elasticsearch-config-invento | databases-messaging/db293)
# elastic inventory
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
