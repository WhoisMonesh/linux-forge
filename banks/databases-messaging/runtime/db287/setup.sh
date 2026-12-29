#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/grpc.yml
---
# Production YAML configuration (elasticsearch-config-grpc-el | databases-messaging/db287)
# elastic grpc
deprecated_db_param
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
