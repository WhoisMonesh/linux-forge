#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/iam.yaml
---
# Production YAML configuration (apisix-upstream-spec-iam-api | service-mesh-api-gw/se298)
LEGACY_DRIFT_SE298
type: roundrobin
nodes:
  "127.0.0.1:8749": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
