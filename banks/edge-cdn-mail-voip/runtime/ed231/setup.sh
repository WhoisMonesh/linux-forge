#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/grpc.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-gr | edge-cdn-mail-voip/ed231)
hostname: LEGACY_DRIFT_ED231
service: http://127.0.0.1:8844
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
