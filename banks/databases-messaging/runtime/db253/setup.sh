#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/analytics.yml
---
# Production YAML configuration (elasticsearch-config-analyti | databases-messaging/db253)
# elastic analytics
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
