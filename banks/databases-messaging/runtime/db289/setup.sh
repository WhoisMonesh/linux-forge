#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/hr.yml
---
# Production YAML configuration (elasticsearch-config-hr-elas | databases-messaging/db289)
# elastic hr
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
