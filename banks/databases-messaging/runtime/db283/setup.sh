#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/fraud.yml
---
# Production YAML configuration (elasticsearch-config-fraud-e | databases-messaging/db283)
# elastic fraud
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
