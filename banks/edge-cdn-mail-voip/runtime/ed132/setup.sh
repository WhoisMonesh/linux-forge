#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/auto.conf
# Production configuration: auto.conf (squid-acl-policy-auto-squid | ed132)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED132 dstdomain .auto.internal
http_access allow allow_auto
# End of managed configuration (ed132)
EOF
