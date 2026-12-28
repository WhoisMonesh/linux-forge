#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/fed.conf
# Production configuration: fed.conf (squid-acl-policy-fed-squid | ed159)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED159 dstdomain .fed.internal
http_access allow allow_fed
# End of managed configuration (ed159)
EOF
