#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cron.conf
# Production configuration: cron.conf (squid-acl-policy-cron-squid | ed150)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED150 dstdomain .cron.internal
http_access allow allow_cron
# End of managed configuration (ed150)
EOF
