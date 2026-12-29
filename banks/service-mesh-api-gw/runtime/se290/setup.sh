#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/geo.yaml
---
# Production YAML configuration (apisix-upstream-spec-geo-api | service-mesh-api-gw/se290)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8741": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
