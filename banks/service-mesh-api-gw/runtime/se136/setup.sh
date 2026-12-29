#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/blob.yaml
---
# Production YAML configuration (envoy-cluster-config-blob-en | service-mesh-api-gw/se136)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9311
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
