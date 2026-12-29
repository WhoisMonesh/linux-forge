#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/blob.yaml
---
# Production YAML configuration (apisix-upstream-spec-blob-ap | service-mesh-api-gw/se260)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8711": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
