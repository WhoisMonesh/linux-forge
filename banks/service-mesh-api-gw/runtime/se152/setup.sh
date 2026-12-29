#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/db.yaml
---
# Production YAML configuration (envoy-cluster-config-db-envo | service-mesh-api-gw/se152)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9327
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
