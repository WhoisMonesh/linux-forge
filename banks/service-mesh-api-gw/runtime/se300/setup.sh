#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/img.yaml
---
# Production YAML configuration (apisix-upstream-spec-img-api | service-mesh-api-gw/se300)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8751": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
