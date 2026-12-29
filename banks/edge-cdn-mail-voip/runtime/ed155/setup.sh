#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/edge.conf
# Production configuration: edge.conf (squid-acl-policy-edge-squid | ed155)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .edge.internal
http_access allow allow_edge
# End of managed configuration (ed155)
EOF
