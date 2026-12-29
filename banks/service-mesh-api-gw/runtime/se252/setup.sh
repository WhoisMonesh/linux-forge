#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/api.yaml
---
# Production YAML configuration (apisix-upstream-spec-api-api | service-mesh-api-gw/se252)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8703": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
