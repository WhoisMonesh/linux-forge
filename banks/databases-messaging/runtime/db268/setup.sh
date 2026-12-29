#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/crm.yml
---
# Production YAML configuration (elasticsearch-config-crm-ela | databases-messaging/db268)
# elastic crm
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
