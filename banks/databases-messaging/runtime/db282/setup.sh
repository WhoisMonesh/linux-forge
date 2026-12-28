#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/forum.yml
---
# Production YAML configuration (elasticsearch-config-forum-e | databases-messaging/db282)
# elastic forum
LEGACY_DRIFT_DB282
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
