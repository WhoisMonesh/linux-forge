#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/admin.yml
---
# Production YAML configuration (elasticsearch-config-admin-e | databases-messaging/db252)
# elastic admin
LEGACY_DRIFT_DB252
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
