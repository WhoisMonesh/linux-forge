#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/identity.yml
---
# Production YAML configuration (elasticsearch-config-identit | databases-messaging/db290)
# elastic identity
LEGACY_DRIFT_DB290
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
