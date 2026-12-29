#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/edge.yaml
---
# Production YAML configuration (apisix-upstream-spec-edge-ap | service-mesh-api-gw/se279)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8730": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
