#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/data.yaml
---
# Production YAML configuration (envoy-cluster-config-data-en | service-mesh-api-gw/se151)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9326
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
