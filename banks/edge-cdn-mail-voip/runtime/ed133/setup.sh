#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/bak.conf
# Production configuration: bak.conf (squid-acl-policy-bak-squid | ed133)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .bak.internal
http_access allow allow_bak
# End of managed configuration (ed133)
EOF
