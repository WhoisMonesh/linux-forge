#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/fed.yaml
---
# Production YAML configuration (envoy-cluster-config-fed-env | service-mesh-api-gw/se159)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9334
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
