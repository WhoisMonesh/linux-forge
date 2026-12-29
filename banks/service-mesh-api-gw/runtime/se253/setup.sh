#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/app.yaml
---
# Production YAML configuration (apisix-upstream-spec-app-api | service-mesh-api-gw/se253)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8704": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
