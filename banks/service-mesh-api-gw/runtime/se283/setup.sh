#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/fed.yaml
---
# Production YAML configuration (apisix-upstream-spec-fed-api | service-mesh-api-gw/se283)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8734": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
