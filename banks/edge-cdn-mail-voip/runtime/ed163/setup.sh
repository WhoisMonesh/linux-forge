#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/flow.conf
# Production configuration: flow.conf (squid-acl-policy-flow-squid | ed163)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED163 dstdomain .flow.internal
http_access allow allow_flow
# End of managed configuration (ed163)
EOF
