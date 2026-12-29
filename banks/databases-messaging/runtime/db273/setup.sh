#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/email.yml
---
# Production YAML configuration (elasticsearch-config-email-e | databases-messaging/db273)
# elastic email
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
