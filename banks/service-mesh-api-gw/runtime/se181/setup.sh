#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/kiosk.yaml
---
# Production YAML configuration (envoy-cluster-config-kiosk-e | service-mesh-api-gw/se181)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9356
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
