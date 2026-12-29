#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/geo.yml
---
# Production YAML configuration (elasticsearch-config-geo-ela | databases-messaging/db285)
# elastic geo
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
