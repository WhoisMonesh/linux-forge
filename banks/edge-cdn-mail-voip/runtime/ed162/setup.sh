#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/flag.conf
# Production configuration: flag.conf (squid-acl-policy-flag-squid | ed162)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED162 dstdomain .flag.internal
http_access allow allow_flag
# End of managed configuration (ed162)
EOF
