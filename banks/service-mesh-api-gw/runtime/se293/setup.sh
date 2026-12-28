#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/grpc.yaml
---
# Production YAML configuration (apisix-upstream-spec-grpc-ap | service-mesh-api-gw/se293)
LEGACY_DRIFT_SE293
type: roundrobin
nodes:
  "127.0.0.1:8744": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
