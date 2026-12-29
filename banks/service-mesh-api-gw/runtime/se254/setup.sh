#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/arch.yaml
---
# Production YAML configuration (apisix-upstream-spec-arch-ap | service-mesh-api-gw/se254)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8705": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
