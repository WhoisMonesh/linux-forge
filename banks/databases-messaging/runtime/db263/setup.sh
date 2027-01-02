#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/cdn.yml
---
# Production YAML configuration (elasticsearch-config-cdn-ela | databases-messaging/db263)
# elastic cdn
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
