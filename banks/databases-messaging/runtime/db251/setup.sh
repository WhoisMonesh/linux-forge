#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/accounts.yml
---
# Production YAML configuration (elasticsearch-config-account | databases-messaging/db251)
# elastic accounts
LEGACY_DRIFT_DB251
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
