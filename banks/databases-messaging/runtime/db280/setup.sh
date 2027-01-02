#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/flags.yml
---
# Production YAML configuration (elasticsearch-config-flags-e | databases-messaging/db280)
# elastic flags
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
