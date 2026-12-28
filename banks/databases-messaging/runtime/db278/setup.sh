#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/files.yml
---
# Production YAML configuration (elasticsearch-config-files-e | databases-messaging/db278)
# elastic files
LEGACY_DRIFT_DB278
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
