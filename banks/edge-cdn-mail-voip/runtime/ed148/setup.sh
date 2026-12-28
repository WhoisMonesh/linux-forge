#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/core.conf
# Production configuration: core.conf (squid-acl-policy-core-squid | ed148)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED148 dstdomain .core.internal
http_access allow allow_core
# End of managed configuration (ed148)
EOF
