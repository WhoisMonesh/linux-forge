#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/assets.yml
---
# Production YAML configuration (elasticsearch-config-assets- | databases-messaging/db255)
# elastic assets
LEGACY_DRIFT_DB255
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
