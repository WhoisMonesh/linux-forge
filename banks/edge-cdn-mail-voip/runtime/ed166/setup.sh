#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/geo.conf
# Production configuration: geo.conf (squid-acl-policy-geo-squid | ed166)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED166 dstdomain .geo.internal
http_access allow allow_geo
# End of managed configuration (ed166)
EOF
