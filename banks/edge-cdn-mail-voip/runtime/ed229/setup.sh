#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/git.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-gi | edge-cdn-mail-voip/ed229)
hostname: LEGACY_DRIFT_ED229
service: http://127.0.0.1:8842
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
