#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/auth.yaml
---
# Production YAML configuration (apisix-upstream-spec-auth-ap | service-mesh-api-gw/se255)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8706": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
