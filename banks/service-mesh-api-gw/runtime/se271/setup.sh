#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cms.yaml
---
# Production YAML configuration (apisix-upstream-spec-cms-api | service-mesh-api-gw/se271)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8722": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
