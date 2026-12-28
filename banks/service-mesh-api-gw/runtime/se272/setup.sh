#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/core.yaml
---
# Production YAML configuration (apisix-upstream-spec-core-ap | service-mesh-api-gw/se272)
LEGACY_DRIFT_SE272
type: roundrobin
nodes:
  "127.0.0.1:8723": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
