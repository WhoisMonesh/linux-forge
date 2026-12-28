#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/flow.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-fl | edge-cdn-mail-voip/ed225)
hostname: LEGACY_DRIFT_ED225
service: http://127.0.0.1:8838
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
