#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/docs.yaml
---
# Production YAML configuration (envoy-cluster-config-docs-en | service-mesh-api-gw/se154)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9329
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
