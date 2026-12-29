#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/batch.yaml
---
# Production YAML configuration (envoy-cluster-config-batch-e | service-mesh-api-gw/se134)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9309
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
