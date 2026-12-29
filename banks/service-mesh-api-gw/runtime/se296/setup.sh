#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/hook.yaml
---
# Production YAML configuration (apisix-upstream-spec-hook-ap | service-mesh-api-gw/se296)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8747": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
