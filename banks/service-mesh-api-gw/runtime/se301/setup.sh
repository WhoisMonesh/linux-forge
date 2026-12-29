#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/ing.yaml
---
# Production YAML configuration (apisix-upstream-spec-ing-api | service-mesh-api-gw/se301)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8752": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
