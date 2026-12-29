#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/checkout.yml
---
# Production YAML configuration (elasticsearch-config-checkou | databases-messaging/db265)
# elastic checkout
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
