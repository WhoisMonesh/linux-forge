#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/auto.yaml
---
# Production YAML configuration (envoy-cluster-config-auto-en | service-mesh-api-gw/se132)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9307
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
