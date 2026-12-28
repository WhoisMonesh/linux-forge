#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/bak.conf
# Production configuration: bak.conf (squid-acl-policy-bak-squid | ed133)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED133 dstdomain .bak.internal
http_access allow allow_bak
# End of managed configuration (ed133)
EOF
