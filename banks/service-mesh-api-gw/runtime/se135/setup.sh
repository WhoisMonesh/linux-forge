#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/bill.yaml
---
# Production YAML configuration (envoy-cluster-config-bill-en | service-mesh-api-gw/se135)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9310
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
