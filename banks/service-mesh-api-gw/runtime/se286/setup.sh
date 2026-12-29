#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/flag.yaml
---
# Production YAML configuration (apisix-upstream-spec-flag-ap | service-mesh-api-gw/se286)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8737": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
