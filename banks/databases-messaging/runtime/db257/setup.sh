#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/auth.yml
---
# Production YAML configuration (elasticsearch-config-auth-el | databases-messaging/db257)
# elastic auth
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
