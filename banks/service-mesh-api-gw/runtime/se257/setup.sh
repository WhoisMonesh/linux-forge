#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/bak.yaml
---
# Production YAML configuration (apisix-upstream-spec-bak-api | service-mesh-api-gw/se257)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8708": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
