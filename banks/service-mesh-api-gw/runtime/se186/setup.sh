#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/meta.yaml
---
# Production YAML configuration (envoy-cluster-config-meta-en | service-mesh-api-gw/se186)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9361
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
