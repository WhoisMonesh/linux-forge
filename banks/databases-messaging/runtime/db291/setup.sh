#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/images.yml
---
# Production YAML configuration (elasticsearch-config-images- | databases-messaging/db291)
# elastic images
LEGACY_DRIFT_DB291
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
