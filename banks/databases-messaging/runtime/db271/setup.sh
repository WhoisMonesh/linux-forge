#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/docs.yml
---
# Production YAML configuration (elasticsearch-config-docs-el | databases-messaging/db271)
# elastic docs
LEGACY_DRIFT_DB271
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
