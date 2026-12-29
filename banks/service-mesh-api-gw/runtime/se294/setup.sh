#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/gw.yaml
---
# Production YAML configuration (apisix-upstream-spec-gw-apis | service-mesh-api-gw/se294)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8745": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
