#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/grpc.yaml
---
# Production YAML configuration (envoy-cluster-config-grpc-en | service-mesh-api-gw/se169)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9344
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
