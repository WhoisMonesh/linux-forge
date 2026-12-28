#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/api.conf
# Production configuration: api.conf (squid-acl-policy-api-squid | ed128)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED128 dstdomain .api.internal
http_access allow allow_api
# End of managed configuration (ed128)
EOF
