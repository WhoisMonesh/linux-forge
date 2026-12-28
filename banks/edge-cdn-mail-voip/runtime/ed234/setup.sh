#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/hook.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ho | edge-cdn-mail-voip/ed234)
hostname: LEGACY_DRIFT_ED234
service: http://127.0.0.1:8847
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
