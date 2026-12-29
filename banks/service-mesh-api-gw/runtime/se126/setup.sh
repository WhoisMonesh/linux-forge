#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/adm.yaml
---
# Production YAML configuration (envoy-cluster-config-adm-env | service-mesh-api-gw/se126)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9301
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
