#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/etl.conf
# Production configuration: etl.conf (squid-acl-policy-etl-squid | ed156)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED156 dstdomain .etl.internal
http_access allow allow_etl
# End of managed configuration (ed156)
EOF
