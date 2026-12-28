#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/mail.conf
# Production configuration: mail.conf (squid-acl-policy-mail-squid | ed183)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED183 dstdomain .mail.internal
http_access allow allow_mail
# End of managed configuration (ed183)
EOF
