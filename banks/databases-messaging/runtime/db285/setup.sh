#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/geo.yml
---
# Production YAML configuration (elasticsearch-config-geo-ela | databases-messaging/db285)
# elastic geo
LEGACY_DRIFT_DB285
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
