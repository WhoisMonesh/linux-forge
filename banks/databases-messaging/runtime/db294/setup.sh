#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/invoice.yml
---
# Production YAML configuration (elasticsearch-config-invoice | databases-messaging/db294)
# elastic invoice
LEGACY_DRIFT_DB294
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
