#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/chat.yaml
---
# Production YAML configuration (apisix-upstream-spec-chat-ap | service-mesh-api-gw/se268)
LEGACY_DRIFT_SE268
type: roundrobin
nodes:
  "127.0.0.1:8719": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
