#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/ha.conf
# Production configuration: ha.conf (squid-acl-policy-ha-squid | ed171)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .ha.internal
http_access allow allow_ha
# End of managed configuration (ed171)
EOF
