#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/flow.yaml
---
# Production YAML configuration (apisix-upstream-spec-flow-ap | service-mesh-api-gw/se287)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8738": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
