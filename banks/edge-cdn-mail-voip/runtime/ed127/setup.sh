#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/alert.conf
# Production configuration: alert.conf (squid-acl-policy-alert-squid | ed127)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED127 dstdomain .alert.internal
http_access allow allow_alert
# End of managed configuration (ed127)
EOF
