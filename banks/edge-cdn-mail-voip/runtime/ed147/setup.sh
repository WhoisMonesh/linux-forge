#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cms.conf
# Production configuration: cms.conf (squid-acl-policy-cms-squid | ed147)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .cms.internal
http_access allow allow_cms
# End of managed configuration (ed147)
EOF
