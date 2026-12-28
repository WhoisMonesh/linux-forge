#!/usr/bin/env bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/job.yml
---
# Production YAML configuration (cloudflare-tunnel-ingress-jo | edge-cdn-mail-voip/ed241)
hostname: LEGACY_DRIFT_ED241
service: http://127.0.0.1:8854
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
