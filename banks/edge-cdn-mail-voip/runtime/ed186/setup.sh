#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/meta.conf
# Production configuration: meta.conf (squid-acl-policy-meta-squid | ed186)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .meta.internal
http_access allow allow_meta
# End of managed configuration (ed186)
EOF
