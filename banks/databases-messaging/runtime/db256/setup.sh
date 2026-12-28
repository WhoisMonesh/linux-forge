#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/audit.yml
---
# Production YAML configuration (elasticsearch-config-audit-e | databases-messaging/db256)
# elastic audit
LEGACY_DRIFT_DB256
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
