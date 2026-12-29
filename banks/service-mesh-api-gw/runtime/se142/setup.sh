#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cdn.yaml
---
# Production YAML configuration (envoy-cluster-config-cdn-env | service-mesh-api-gw/se142)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9317
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
