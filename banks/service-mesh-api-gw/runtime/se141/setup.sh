#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cart.yaml
---
# Production YAML configuration (envoy-cluster-config-cart-en | service-mesh-api-gw/se141)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9316
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
