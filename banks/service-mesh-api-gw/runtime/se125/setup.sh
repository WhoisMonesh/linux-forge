#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/acct.yaml
---
# Production YAML configuration (envoy-cluster-config-acct-en | service-mesh-api-gw/se125)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9300
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
