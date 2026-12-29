#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cdn.yaml
---
# Production YAML configuration (apisix-upstream-spec-cdn-api | service-mesh-api-gw/se266)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8717": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
