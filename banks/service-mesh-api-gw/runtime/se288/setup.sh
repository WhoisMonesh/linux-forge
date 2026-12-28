#!/usr/bin/env bash
mkdir -p /etc/apisix/upstreams
cat <<'EOF' > /etc/apisix/upstreams/form.yaml
---
# Production YAML configuration (apisix-upstream-spec-form-ap | service-mesh-api-gw/se288)
LEGACY_DRIFT_SE288
type: roundrobin
nodes:
  "127.0.0.1:8739": 1
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
