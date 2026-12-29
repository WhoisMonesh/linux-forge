#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/loyalty.yml
---
# Production YAML configuration (elasticsearch-config-loyalty | databases-messaging/db300)
# elastic loyalty
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
