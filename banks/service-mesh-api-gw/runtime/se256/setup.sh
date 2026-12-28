#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/auto.yaml
---
# Production YAML configuration (apisix-upstream-spec-auto-ap | service-mesh-api-gw/se256)
LEGACY_DRIFT_SE256
type: roundrobin
nodes:
  "127.0.0.1:8707": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
