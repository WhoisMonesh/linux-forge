#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/iam.conf
# Production configuration: iam.conf (squid-acl-policy-iam-squid | ed174)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .iam.internal
http_access allow allow_iam
# End of managed configuration (ed174)
EOF
