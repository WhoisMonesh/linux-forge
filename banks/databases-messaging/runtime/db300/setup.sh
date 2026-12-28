#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/loyalty.yml
---
# Production YAML configuration (elasticsearch-config-loyalty | databases-messaging/db300)
# elastic loyalty
LEGACY_DRIFT_DB300
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
