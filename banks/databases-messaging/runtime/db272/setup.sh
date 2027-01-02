#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/downloads.yml
---
# Production YAML configuration (elasticsearch-config-downloa | databases-messaging/db272)
# elastic downloads
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
