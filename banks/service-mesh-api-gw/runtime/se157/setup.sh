#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/evt.yaml
---
# Production YAML configuration (envoy-cluster-config-evt-env | service-mesh-api-gw/se157)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9332
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
