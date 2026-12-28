#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/log.yaml
---
# Production YAML configuration (apisix-upstream-spec-log-api | service-mesh-api-gw/se306)
LEGACY_DRIFT_SE306
type: roundrobin
nodes:
  "127.0.0.1:8757": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
