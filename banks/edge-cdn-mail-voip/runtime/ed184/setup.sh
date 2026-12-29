#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/map.conf
# Production configuration: map.conf (squid-acl-policy-map-squid | ed184)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .map.internal
http_access allow allow_map
# End of managed configuration (ed184)
EOF
