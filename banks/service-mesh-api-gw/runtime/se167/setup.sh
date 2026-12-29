#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/git.yaml
---
# Production YAML configuration (envoy-cluster-config-git-env | service-mesh-api-gw/se167)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9342
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
