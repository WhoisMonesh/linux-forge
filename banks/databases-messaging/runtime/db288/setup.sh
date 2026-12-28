#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/helpdesk.yml
---
# Production YAML configuration (elasticsearch-config-helpdes | databases-messaging/db288)
# elastic helpdesk
LEGACY_DRIFT_DB288
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
