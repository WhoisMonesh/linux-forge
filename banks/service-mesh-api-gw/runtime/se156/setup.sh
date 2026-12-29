#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/etl.yaml
---
# Production YAML configuration (envoy-cluster-config-etl-env | service-mesh-api-gw/se156)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9331
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
