#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/hr.conf
# Production configuration: hr.conf (squid-acl-policy-hr-squid | ed173)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED173 dstdomain .hr.internal
http_access allow allow_hr
# End of managed configuration (ed173)
EOF
