#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/arch.yaml
---
# Production YAML configuration (envoy-cluster-config-arch-en | service-mesh-api-gw/se130)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9305
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
