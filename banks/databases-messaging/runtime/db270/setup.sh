#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/data.yml
---
# Production YAML configuration (elasticsearch-config-data-el | databases-messaging/db270)
# elastic data
LEGACY_DRIFT_DB270
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
