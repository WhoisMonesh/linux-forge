#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/bus.yaml
---
# Production YAML configuration (apisix-upstream-spec-bus-api | service-mesh-api-gw/se262)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8713": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
