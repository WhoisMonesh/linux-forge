#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/file.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-fi | edge-cdn-mail-voip/ed222)
hostname: LEGACY_DRIFT_ED222
service: http://127.0.0.1:8835
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
