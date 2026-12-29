#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/catalog.yml
---
# Production YAML configuration (elasticsearch-config-catalog | databases-messaging/db262)
# elastic catalog
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
