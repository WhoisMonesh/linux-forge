#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/boot.yaml
---
# Production YAML configuration (envoy-cluster-config-boot-en | service-mesh-api-gw/se137)
LEGACY_DRIFT_SE137
type: STRICT_DNS
connect_timeout: 2s
# port 9312
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
