#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/kiosk.conf
# Production configuration: kiosk.conf (squid-acl-policy-kiosk-squid | ed181)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED181 dstdomain .kiosk.internal
http_access allow allow_kiosk
# End of managed configuration (ed181)
EOF
