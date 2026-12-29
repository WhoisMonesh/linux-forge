#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/map.yaml
---
# Production YAML configuration (apisix-upstream-spec-map-api | service-mesh-api-gw/se308)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8759": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
