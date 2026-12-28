#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/bill.conf
# Production configuration: bill.conf (squid-acl-policy-bill-squid | ed135)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED135 dstdomain .bill.internal
http_access allow allow_bill
# End of managed configuration (ed135)
EOF
