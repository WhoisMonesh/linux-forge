#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/img.yaml
---
# Production YAML configuration (envoy-cluster-config-img-env | service-mesh-api-gw/se176)
LEGACY_DRIFT_SE176
type: STRICT_DNS
connect_timeout: 2s
# port 9351
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
