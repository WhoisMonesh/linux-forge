#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/dns.conf
# Production configuration: dns.conf (squid-acl-policy-dns-squid | ed153)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .dns.internal
http_access allow allow_dns
# End of managed configuration (ed153)
EOF
