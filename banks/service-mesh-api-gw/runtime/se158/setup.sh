#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/exp.yaml
---
# Production YAML configuration (envoy-cluster-config-exp-env | service-mesh-api-gw/se158)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9333
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
