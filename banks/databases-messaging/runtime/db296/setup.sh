#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/kiosk.yml
---
# Production YAML configuration (elasticsearch-config-kiosk-e | databases-messaging/db296)
# elastic kiosk
LEGACY_DRIFT_DB296
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
