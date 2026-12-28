#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/file.yaml
---
# Production YAML configuration (apisix-upstream-spec-file-ap | service-mesh-api-gw/se284)
LEGACY_DRIFT_SE284
type: roundrobin
nodes:
  "127.0.0.1:8735": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
