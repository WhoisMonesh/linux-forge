#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/blog.yml
---
# Production YAML configuration (elasticsearch-config-blog-el | databases-messaging/db259)
# elastic blog
LEGACY_DRIFT_DB259
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
