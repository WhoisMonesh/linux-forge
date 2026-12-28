#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/gw.conf
# Production configuration: gw.conf (squid-acl-policy-gw-squid | ed170)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED170 dstdomain .gw.internal
http_access allow allow_gw
# End of managed configuration (ed170)
EOF
