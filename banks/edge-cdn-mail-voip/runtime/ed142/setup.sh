#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cdn.conf
# Production configuration: cdn.conf (squid-acl-policy-cdn-squid | ed142)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED142 dstdomain .cdn.internal
http_access allow allow_cdn
# End of managed configuration (ed142)
EOF
