#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/docs.yaml
---
# Production YAML configuration (apisix-upstream-spec-docs-ap | service-mesh-api-gw/se278)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8729": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
