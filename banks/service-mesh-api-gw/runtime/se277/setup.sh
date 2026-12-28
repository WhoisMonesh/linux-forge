#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/dns.yaml
---
# Production YAML configuration (apisix-upstream-spec-dns-api | service-mesh-api-gw/se277)
LEGACY_DRIFT_SE277
type: roundrobin
nodes:
  "127.0.0.1:8728": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
