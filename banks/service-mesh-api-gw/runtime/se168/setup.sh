#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/gql.yaml
---
# Production YAML configuration (envoy-cluster-config-gql-env | service-mesh-api-gw/se168)
LEGACY_DRIFT_SE168
type: STRICT_DNS
connect_timeout: 2s
# port 9343
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
