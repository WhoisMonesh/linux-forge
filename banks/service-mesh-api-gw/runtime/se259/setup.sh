#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/bill.yaml
---
# Production YAML configuration (apisix-upstream-spec-bill-ap | service-mesh-api-gw/se259)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8710": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
