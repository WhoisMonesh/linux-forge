#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/alert.yaml
---
# Production YAML configuration (apisix-upstream-spec-alert-a | service-mesh-api-gw/se251)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8702": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
