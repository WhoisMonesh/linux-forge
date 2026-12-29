#!/usr/bin/env bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/job.yaml
---
# Production YAML configuration (envoy-cluster-config-job-env | service-mesh-api-gw/se179)
deprecated_mesh_val
type: STRICT_DNS
connect_timeout: 2s
# port 9354
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
