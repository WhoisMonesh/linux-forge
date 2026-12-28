#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/arch.conf
# Production configuration: arch.conf (squid-acl-policy-arch-squid | ed130)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED130 dstdomain .arch.internal
http_access allow allow_arch
# End of managed configuration (ed130)
EOF
