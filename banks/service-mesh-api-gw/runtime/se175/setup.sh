#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/idx.yaml
---
# Production YAML configuration (envoy-cluster-config-idx-env | service-mesh-api-gw/se175)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9350
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
