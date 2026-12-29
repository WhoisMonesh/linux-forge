#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/data.conf
# Production configuration: data.conf (squid-acl-policy-data-squid | ed151)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .data.internal
http_access allow allow_data
# End of managed configuration (ed151)
EOF
