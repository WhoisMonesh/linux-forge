#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/flag.yaml
---
# Production YAML configuration (envoy-cluster-config-flag-en | service-mesh-api-gw/se162)
LEGACY_DRIFT_SE162
type: STRICT_DNS
connect_timeout: 2s
# port 9337
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
