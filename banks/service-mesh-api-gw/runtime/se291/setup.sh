#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/git.yaml
---
# Production YAML configuration (apisix-upstream-spec-git-api | service-mesh-api-gw/se291)
LEGACY_DRIFT_SE291
type: roundrobin
nodes:
  "127.0.0.1:8742": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
