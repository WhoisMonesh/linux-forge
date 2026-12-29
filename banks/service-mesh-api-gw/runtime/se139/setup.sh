#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cache.yaml
---
# Production YAML configuration (envoy-cluster-config-cache-e | service-mesh-api-gw/se139)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9314
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
