#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/kiosk.yaml
---
# Production YAML configuration (apisix-upstream-spec-kiosk-a | service-mesh-api-gw/se305)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8756": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
