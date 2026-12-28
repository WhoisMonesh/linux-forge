#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/flags.yml
---
# Production YAML configuration (elasticsearch-config-flags-e | databases-messaging/db280)
# elastic flags
LEGACY_DRIFT_DB280
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
