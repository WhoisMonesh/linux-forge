#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/auth.conf
# Production configuration: auth.conf (squid-acl-policy-auth-squid | ed131)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED131 dstdomain .auth.internal
http_access allow allow_auth
# End of managed configuration (ed131)
EOF
