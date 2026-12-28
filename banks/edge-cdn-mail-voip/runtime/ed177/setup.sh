#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/ing.conf
# Production configuration: ing.conf (squid-acl-policy-ing-squid | ed177)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED177 dstdomain .ing.internal
http_access allow allow_ing
# End of managed configuration (ed177)
EOF
