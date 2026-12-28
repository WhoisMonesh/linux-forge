#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/export.yml
---
# Production YAML configuration (elasticsearch-config-export- | databases-messaging/db276)
# elastic export
LEGACY_DRIFT_DB276
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
