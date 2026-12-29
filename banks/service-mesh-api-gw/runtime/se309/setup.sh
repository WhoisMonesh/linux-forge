#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/mesh.yaml
---
# Production YAML configuration (apisix-upstream-spec-mesh-ap | service-mesh-api-gw/se309)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8760": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
