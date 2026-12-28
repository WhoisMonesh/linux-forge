#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/chat.yml
---
# Production YAML configuration (elasticsearch-config-chat-el | databases-messaging/db264)
# elastic chat
LEGACY_DRIFT_DB264
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
