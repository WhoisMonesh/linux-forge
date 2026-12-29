#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/ci.yaml
---
# Production YAML configuration (envoy-cluster-config-ci-envo | service-mesh-api-gw/se145)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9320
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
