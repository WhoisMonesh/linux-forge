#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/hr.yml
---
# Production YAML configuration (elasticsearch-config-hr-elas | databases-messaging/db289)
# elastic hr
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
