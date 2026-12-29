#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/flow.yaml
---
# Production YAML configuration (envoy-cluster-config-flow-en | service-mesh-api-gw/se163)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9338
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
