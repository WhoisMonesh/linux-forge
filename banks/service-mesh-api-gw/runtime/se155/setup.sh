#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/edge.yaml
---
# Production YAML configuration (envoy-cluster-config-edge-en | service-mesh-api-gw/se155)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9330
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
