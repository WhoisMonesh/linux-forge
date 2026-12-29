#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/ci.yaml
---
# Production YAML configuration (apisix-upstream-spec-ci-apis | service-mesh-api-gw/se269)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8720": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
