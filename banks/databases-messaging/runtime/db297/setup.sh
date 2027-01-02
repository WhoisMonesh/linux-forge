#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/ledger.yml
---
# Production YAML configuration (elasticsearch-config-ledger- | databases-messaging/db297)
# elastic ledger
autovacuum_off
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
