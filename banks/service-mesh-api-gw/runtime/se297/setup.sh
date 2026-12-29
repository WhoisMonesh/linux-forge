#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/hr.yaml
---
# Production YAML configuration (apisix-upstream-spec-hr-apis | service-mesh-api-gw/se297)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8748": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
