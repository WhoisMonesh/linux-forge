#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/chat.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ch | edge-cdn-mail-voip/ed206)
hostname: LEGACY_DRIFT_ED206
service: http://127.0.0.1:8819
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
