#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/fin.yaml
---
# Production YAML configuration (apisix-upstream-spec-fin-api | service-mesh-api-gw/se285)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8736": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
