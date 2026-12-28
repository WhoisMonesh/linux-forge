#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/crm.conf
# Production configuration: crm.conf (squid-acl-policy-crm-squid | ed149)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED149 dstdomain .crm.internal
http_access allow allow_crm
# End of managed configuration (ed149)
EOF
