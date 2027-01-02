#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/ing.yaml
---
# Production YAML configuration (envoy-cluster-config-ing-env | service-mesh-api-gw/se177)
mtls_mode_disabled
type: STRICT_DNS
connect_timeout: 2s
# port 9352
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
