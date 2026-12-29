#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/hook.yaml
---
# Production YAML configuration (envoy-cluster-config-hook-en | service-mesh-api-gw/se172)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9347
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
