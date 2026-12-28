#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/gql.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-gq | edge-cdn-mail-voip/ed230)
hostname: LEGACY_DRIFT_ED230
service: http://127.0.0.1:8843
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
