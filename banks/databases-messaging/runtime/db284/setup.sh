#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/gateway.yml
---
# Production YAML configuration (elasticsearch-config-gateway | databases-messaging/db284)
# elastic gateway
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
