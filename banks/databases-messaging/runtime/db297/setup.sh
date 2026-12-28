#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/ledger.yml
---
# Production YAML configuration (elasticsearch-config-ledger- | databases-messaging/db297)
# elastic ledger
LEGACY_DRIFT_DB297
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
