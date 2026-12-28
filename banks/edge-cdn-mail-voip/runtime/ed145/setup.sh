#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/ci.conf
# Production configuration: ci.conf (squid-acl-policy-ci-squid | ed145)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED145 dstdomain .ci.internal
http_access allow allow_ci
# End of managed configuration (ed145)
EOF
