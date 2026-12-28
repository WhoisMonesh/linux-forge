#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/booking.yml
---
# Production YAML configuration (elasticsearch-config-booking | databases-messaging/db260)
# elastic booking
LEGACY_DRIFT_DB260
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
