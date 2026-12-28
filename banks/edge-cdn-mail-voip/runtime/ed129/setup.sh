#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/app.conf
# Production configuration: app.conf (squid-acl-policy-app-squid | ed129)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED129 dstdomain .app.internal
http_access allow allow_app
# End of managed configuration (ed129)
EOF
