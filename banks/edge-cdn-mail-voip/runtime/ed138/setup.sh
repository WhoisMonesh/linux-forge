#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/bus.conf
# Production configuration: bus.conf (squid-acl-policy-bus-squid | ed138)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED138 dstdomain .bus.internal
http_access allow allow_bus
# End of managed configuration (ed138)
EOF
