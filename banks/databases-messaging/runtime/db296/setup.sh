#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/kiosk.yml
---
# Production YAML configuration (elasticsearch-config-kiosk-e | databases-messaging/db296)
# elastic kiosk
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
