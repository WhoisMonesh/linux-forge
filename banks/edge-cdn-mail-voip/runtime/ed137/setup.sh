#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/boot.conf
# Production configuration: boot.conf (squid-acl-policy-boot-squid | ed137)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED137 dstdomain .boot.internal
http_access allow allow_boot
# End of managed configuration (ed137)
EOF
