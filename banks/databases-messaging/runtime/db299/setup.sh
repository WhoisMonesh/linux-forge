#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/links.yml
---
# Production YAML configuration (elasticsearch-config-links-e | databases-messaging/db299)
# elastic links
LEGACY_DRIFT_DB299
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
