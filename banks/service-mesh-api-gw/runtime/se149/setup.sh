#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/crm.yaml
---
# Production YAML configuration (envoy-cluster-config-crm-env | service-mesh-api-gw/se149)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9324
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
