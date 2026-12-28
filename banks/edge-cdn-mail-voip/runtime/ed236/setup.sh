#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/iam.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-ia | edge-cdn-mail-voip/ed236)
hostname: LEGACY_DRIFT_ED236
service: http://127.0.0.1:8849
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
