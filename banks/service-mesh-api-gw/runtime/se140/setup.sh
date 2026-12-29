#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/calc.yaml
---
# Production YAML configuration (envoy-cluster-config-calc-en | service-mesh-api-gw/se140)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9315
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
