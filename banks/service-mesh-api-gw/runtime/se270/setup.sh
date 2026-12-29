#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cli.yaml
---
# Production YAML configuration (apisix-upstream-spec-cli-api | service-mesh-api-gw/se270)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8721": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
