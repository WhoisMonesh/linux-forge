#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/ha.yaml
---
# Production YAML configuration (envoy-cluster-config-ha-envo | service-mesh-api-gw/se171)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9346
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
