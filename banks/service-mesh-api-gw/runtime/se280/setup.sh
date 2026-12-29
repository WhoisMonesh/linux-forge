#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/etl.yaml
---
# Production YAML configuration (apisix-upstream-spec-etl-api | service-mesh-api-gw/se280)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8731": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
