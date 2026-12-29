#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/mesh.yaml
---
# Production YAML configuration (envoy-cluster-config-mesh-en | service-mesh-api-gw/se185)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9360
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
