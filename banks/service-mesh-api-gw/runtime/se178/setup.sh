#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/inv.yaml
---
# Production YAML configuration (envoy-cluster-config-inv-env | service-mesh-api-gw/se178)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9353
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
