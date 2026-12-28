#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/graphql.yml
---
# Production YAML configuration (elasticsearch-config-graphql | databases-messaging/db286)
# elastic graphql
LEGACY_DRIFT_DB286
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
