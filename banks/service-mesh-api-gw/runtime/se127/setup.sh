#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/alert.yaml
---
# Production YAML configuration (envoy-cluster-config-alert-e | service-mesh-api-gw/se127)
LEGACY_DRIFT_SE127
type: STRICT_DNS
connect_timeout: 2s
# port 9302
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
