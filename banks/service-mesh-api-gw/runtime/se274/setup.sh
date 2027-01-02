#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/cron.yaml
---
# Production YAML configuration (apisix-upstream-spec-cron-ap | service-mesh-api-gw/se274)
mtls_mode_disabled
type: roundrobin
nodes:
  "127.0.0.1:8725": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
