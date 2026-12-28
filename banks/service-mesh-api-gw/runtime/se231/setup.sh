#!/usr/bin/env bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/grpc.yaml
---
# Production YAML configuration (kong-declarative-route-grpc- | service-mesh-api-gw/se231)
_format_version: "3.0"
services:
  - LEGACY_DRIFT_SE231
    url: http://127.0.0.1:8644
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
