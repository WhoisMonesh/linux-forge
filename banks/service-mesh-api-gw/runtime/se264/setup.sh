#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/calc.yaml
---
# Production YAML configuration (apisix-upstream-spec-calc-ap | service-mesh-api-gw/se264)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8715": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
