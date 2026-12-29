#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cache.yaml
---
# Production YAML configuration (apisix-upstream-spec-cache-a | service-mesh-api-gw/se263)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8714": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
