#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/crm.yaml
---
# Production YAML configuration (apisix-upstream-spec-crm-api | service-mesh-api-gw/se273)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8724": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
