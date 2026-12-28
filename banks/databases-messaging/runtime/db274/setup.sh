#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/erp.yml
---
# Production YAML configuration (elasticsearch-config-erp-ela | databases-messaging/db274)
# elastic erp
LEGACY_DRIFT_DB274
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
