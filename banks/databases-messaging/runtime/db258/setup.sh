#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/billing.yml
---
# Production YAML configuration (elasticsearch-config-billing | databases-messaging/db258)
# elastic billing
LEGACY_DRIFT_DB258
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
