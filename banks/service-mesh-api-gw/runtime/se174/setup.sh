#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/iam.yaml
---
# Production YAML configuration (envoy-cluster-config-iam-env | service-mesh-api-gw/se174)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9349
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
