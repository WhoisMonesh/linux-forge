#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/fin.conf
# Production configuration: fin.conf (squid-acl-policy-fin-squid | ed161)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED161 dstdomain .fin.internal
http_access allow allow_fin
# End of managed configuration (ed161)
EOF
