#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cart.yaml
---
# Production YAML configuration (apisix-upstream-spec-cart-ap | service-mesh-api-gw/se265)
mtls_mode_disabled
type: roundrobin
nodes:
  "127.0.0.1:8716": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
