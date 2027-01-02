#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/catalog.yml
---
# Production YAML configuration (elasticsearch-config-catalog | databases-messaging/db262)
# elastic catalog
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
