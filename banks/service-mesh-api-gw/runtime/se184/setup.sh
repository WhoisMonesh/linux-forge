#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/map.yaml
---
# Production YAML configuration (envoy-cluster-config-map-env | service-mesh-api-gw/se184)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9359
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
