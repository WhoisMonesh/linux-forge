#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/idx.yaml
---
# Production YAML configuration (apisix-upstream-spec-idx-api | service-mesh-api-gw/se299)
LEGACY_DRIFT_SE299
type: roundrobin
nodes:
  "127.0.0.1:8750": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
