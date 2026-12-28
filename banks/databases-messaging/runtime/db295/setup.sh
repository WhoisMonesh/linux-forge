#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/jobs.yml
---
# Production YAML configuration (elasticsearch-config-jobs-el | databases-messaging/db295)
# elastic jobs
LEGACY_DRIFT_DB295
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
