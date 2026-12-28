#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cache.conf
# Production configuration: cache.conf (squid-acl-policy-cache-squid | ed139)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED139 dstdomain .cache.internal
http_access allow allow_cache
# End of managed configuration (ed139)
EOF
