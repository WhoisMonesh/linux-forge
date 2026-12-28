#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/calc.conf
# Production configuration: calc.conf (squid-acl-policy-calc-squid | ed140)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED140 dstdomain .calc.internal
http_access allow allow_calc
# End of managed configuration (ed140)
EOF
