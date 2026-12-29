#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/meta.yaml
---
# Production YAML configuration (apisix-upstream-spec-meta-ap | service-mesh-api-gw/se310)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8761": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
