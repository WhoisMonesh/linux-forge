#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/legal.yml
---
# Production YAML configuration (elasticsearch-config-legal-e | databases-messaging/db298)
# elastic legal
LEGACY_DRIFT_DB298
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
