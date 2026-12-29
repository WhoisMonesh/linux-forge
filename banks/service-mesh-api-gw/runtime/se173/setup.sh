#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/hr.yaml
---
# Production YAML configuration (envoy-cluster-config-hr-envo | service-mesh-api-gw/se173)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9348
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
