#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/fin.yaml
---
# Production YAML configuration (envoy-cluster-config-fin-env | service-mesh-api-gw/se161)
mtls_mode_disabled
type: STRICT_DNS
connect_timeout: 2s
# port 9336
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
