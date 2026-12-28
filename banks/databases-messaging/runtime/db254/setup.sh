#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/api.yml
---
# Production YAML configuration (elasticsearch-config-api-ela | databases-messaging/db254)
# elastic api
LEGACY_DRIFT_DB254
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
