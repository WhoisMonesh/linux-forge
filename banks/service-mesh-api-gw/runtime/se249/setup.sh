#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/acct.yaml
---
# Production YAML configuration (apisix-upstream-spec-acct-ap | service-mesh-api-gw/se249)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8700": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
