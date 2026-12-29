#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/bak.yaml
---
# Production YAML configuration (envoy-cluster-config-bak-env | service-mesh-api-gw/se133)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9308
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
