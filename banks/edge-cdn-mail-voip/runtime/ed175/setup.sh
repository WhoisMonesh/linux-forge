#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/idx.conf
# Production configuration: idx.conf (squid-acl-policy-idx-squid | ed175)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .idx.internal
http_access allow allow_idx
# End of managed configuration (ed175)
EOF
