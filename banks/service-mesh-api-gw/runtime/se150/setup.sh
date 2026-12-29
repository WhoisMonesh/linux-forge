#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/cron.yaml
---
# Production YAML configuration (envoy-cluster-config-cron-en | service-mesh-api-gw/se150)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9325
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
