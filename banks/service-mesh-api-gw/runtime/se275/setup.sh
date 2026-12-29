#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/data.yaml
---
# Production YAML configuration (apisix-upstream-spec-data-ap | service-mesh-api-gw/se275)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8726": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
