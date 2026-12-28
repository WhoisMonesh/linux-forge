#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/cms.yml
---
# Production YAML configuration (elasticsearch-config-cms-ela | databases-messaging/db266)
# elastic cms
LEGACY_DRIFT_DB266
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
