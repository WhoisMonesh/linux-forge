#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/api.yaml
---
# Production YAML configuration (envoy-cluster-config-api-env | service-mesh-api-gw/se128)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9303
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
