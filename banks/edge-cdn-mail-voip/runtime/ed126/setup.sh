#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/adm.conf
# Production configuration: adm.conf (squid-acl-policy-adm-squid | ed126)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED126 dstdomain .adm.internal
http_access allow allow_adm
# End of managed configuration (ed126)
EOF
