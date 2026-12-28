#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/img.conf
# Production configuration: img.conf (squid-acl-policy-img-squid | ed176)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED176 dstdomain .img.internal
http_access allow allow_img
# End of managed configuration (ed176)
EOF
