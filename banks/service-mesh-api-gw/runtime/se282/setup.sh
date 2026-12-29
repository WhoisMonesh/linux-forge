#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/exp.yaml
---
# Production YAML configuration (apisix-upstream-spec-exp-api | service-mesh-api-gw/se282)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8733": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
