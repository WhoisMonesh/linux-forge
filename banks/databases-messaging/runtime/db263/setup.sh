#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/cdn.yml
---
# Production YAML configuration (elasticsearch-config-cdn-ela | databases-messaging/db263)
# elastic cdn
LEGACY_DRIFT_DB263
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
