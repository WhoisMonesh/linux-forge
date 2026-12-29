#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/ha.yaml
---
# Production YAML configuration (apisix-upstream-spec-ha-apis | service-mesh-api-gw/se295)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8746": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
