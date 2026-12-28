#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/mail.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ma | edge-cdn-mail-voip/ed245)
hostname: LEGACY_DRIFT_ED245
service: http://127.0.0.1:8858
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
