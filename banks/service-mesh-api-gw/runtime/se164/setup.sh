#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/form.yaml
---
# Production YAML configuration (envoy-cluster-config-form-en | service-mesh-api-gw/se164)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9339
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
