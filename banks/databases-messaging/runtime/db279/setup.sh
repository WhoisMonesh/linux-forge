#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/finance.yml
---
# Production YAML configuration (elasticsearch-config-finance | databases-messaging/db279)
# elastic finance
LEGACY_DRIFT_DB279
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
