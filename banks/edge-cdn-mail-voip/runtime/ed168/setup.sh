#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/gql.conf
# Production configuration: gql.conf (squid-acl-policy-gql-squid | ed168)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED168 dstdomain .gql.internal
http_access allow allow_gql
# End of managed configuration (ed168)
EOF
