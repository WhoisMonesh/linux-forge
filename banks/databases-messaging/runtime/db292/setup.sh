#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/ingest.yml
---
# Production YAML configuration (elasticsearch-config-ingest- | databases-messaging/db292)
# elastic ingest
LEGACY_DRIFT_DB292
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
