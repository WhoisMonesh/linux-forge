#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/gql.yaml
---
# Production YAML configuration (apisix-upstream-spec-gql-api | service-mesh-api-gw/se292)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8743": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
