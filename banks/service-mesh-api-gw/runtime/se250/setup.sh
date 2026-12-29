#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/adm.yaml
---
# Production YAML configuration (apisix-upstream-spec-adm-api | service-mesh-api-gw/se250)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8701": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
