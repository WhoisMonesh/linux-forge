#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/fw.conf
# Production configuration: fw.conf (squid-acl-policy-fw-squid | ed165)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .fw.internal
http_access allow allow_fw
# End of managed configuration (ed165)
EOF
