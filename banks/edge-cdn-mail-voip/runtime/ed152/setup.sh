#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/db.conf
# Production configuration: db.conf (squid-acl-policy-db-squid | ed152)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED152 dstdomain .db.internal
http_access allow allow_db
# End of managed configuration (ed152)
EOF
