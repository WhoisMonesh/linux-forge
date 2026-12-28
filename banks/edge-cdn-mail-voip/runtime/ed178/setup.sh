#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/inv.conf
# Production configuration: inv.conf (squid-acl-policy-inv-squid | ed178)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED178 dstdomain .inv.internal
http_access allow allow_inv
# End of managed configuration (ed178)
EOF
