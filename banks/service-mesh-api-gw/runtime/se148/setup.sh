#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/core.yaml
---
# Production YAML configuration (envoy-cluster-config-core-en | service-mesh-api-gw/se148)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9323
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
