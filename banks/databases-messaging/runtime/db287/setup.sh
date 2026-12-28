#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/grpc.yml
---
# Production YAML configuration (elasticsearch-config-grpc-el | databases-messaging/db287)
# elastic grpc
LEGACY_DRIFT_DB287
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
