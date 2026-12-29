#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cert.yaml
---
# Production YAML configuration (apisix-upstream-spec-cert-ap | service-mesh-api-gw/se267)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8718": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
