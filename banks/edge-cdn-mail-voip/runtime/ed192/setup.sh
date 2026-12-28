#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/arch.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ar | edge-cdn-mail-voip/ed192)
hostname: LEGACY_DRIFT_ED192
service: http://127.0.0.1:8805
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
