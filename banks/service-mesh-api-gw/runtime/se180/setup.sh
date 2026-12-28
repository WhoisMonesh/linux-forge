#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/key.yaml
---
# Production YAML configuration (envoy-cluster-config-key-env | service-mesh-api-gw/se180)
LEGACY_DRIFT_SE180
type: STRICT_DNS
connect_timeout: 2s
# port 9355
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
