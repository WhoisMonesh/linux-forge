#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/log.conf
# Production configuration: log.conf (squid-acl-policy-log-squid | ed182)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .log.internal
http_access allow allow_log
# End of managed configuration (ed182)
EOF
