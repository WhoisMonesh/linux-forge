#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/feed.yml
---
# Production YAML configuration (elasticsearch-config-feed-el | databases-messaging/db277)
# elastic feed
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
