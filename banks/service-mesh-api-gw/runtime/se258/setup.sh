#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/batch.yaml
---
# Production YAML configuration (apisix-upstream-spec-batch-a | service-mesh-api-gw/se258)
LEGACY_DRIFT_SE258
type: roundrobin
nodes:
  "127.0.0.1:8709": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
