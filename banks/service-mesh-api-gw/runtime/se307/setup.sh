#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/mail.yaml
---
# Production YAML configuration (apisix-upstream-spec-mail-ap | service-mesh-api-gw/se307)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8758": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
