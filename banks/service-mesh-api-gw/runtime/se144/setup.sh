#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/chat.yaml
---
# Production YAML configuration (envoy-cluster-config-chat-en | service-mesh-api-gw/se144)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9319
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
