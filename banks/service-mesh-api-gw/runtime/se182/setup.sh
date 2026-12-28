#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/log.yaml
---
# Production YAML configuration (envoy-cluster-config-log-env | service-mesh-api-gw/se182)
LEGACY_DRIFT_SE182
type: STRICT_DNS
connect_timeout: 2s
# port 9357
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
