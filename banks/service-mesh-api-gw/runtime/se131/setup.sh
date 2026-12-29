#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/auth.yaml
---
# Production YAML configuration (envoy-cluster-config-auth-en | service-mesh-api-gw/se131)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9306
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
