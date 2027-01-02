#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/app.yaml
---
# Production YAML configuration (envoy-cluster-config-app-env | service-mesh-api-gw/se129)
mtls_mode_disabled
type: STRICT_DNS
connect_timeout: 2s
# port 9304
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
