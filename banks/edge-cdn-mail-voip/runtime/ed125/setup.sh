#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/acct.conf
# Production configuration: acct.conf (squid-acl-policy-acct-squid | ed125)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED125 dstdomain .acct.internal
http_access allow allow_acct
# End of managed configuration (ed125)
EOF
