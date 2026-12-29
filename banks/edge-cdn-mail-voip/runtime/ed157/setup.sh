#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/evt.conf
# Production configuration: evt.conf (squid-acl-policy-evt-squid | ed157)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .evt.internal
http_access allow allow_evt
# End of managed configuration (ed157)
EOF
