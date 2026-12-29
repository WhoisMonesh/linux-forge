#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/job.yaml
---
# Production YAML configuration (apisix-upstream-spec-job-api | service-mesh-api-gw/se303)
deprecated_mesh_val
type: roundrobin
nodes:
  "127.0.0.1:8754": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
