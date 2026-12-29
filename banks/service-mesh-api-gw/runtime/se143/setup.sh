#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cert.yaml
---
# Production YAML configuration (envoy-cluster-config-cert-en | service-mesh-api-gw/se143)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9318
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
