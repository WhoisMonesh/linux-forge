#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/dns.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-dn | edge-cdn-mail-voip/ed215)
hostname: LEGACY_DRIFT_ED215
service: http://127.0.0.1:8828
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
