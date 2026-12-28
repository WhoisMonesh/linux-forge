#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/file.yaml
---
# Production YAML configuration (envoy-cluster-config-file-en | service-mesh-api-gw/se160)
LEGACY_DRIFT_SE160
type: STRICT_DNS
connect_timeout: 2s
# port 9335
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
