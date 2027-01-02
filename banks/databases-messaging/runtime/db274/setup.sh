#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/erp.yml
---
# Production YAML configuration (elasticsearch-config-erp-ela | databases-messaging/db274)
# elastic erp
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
