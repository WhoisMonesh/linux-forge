#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/erp.yml
---
# Production YAML configuration (elasticsearch-config-erp-ela | databases-messaging/db274)
# elastic erp
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
