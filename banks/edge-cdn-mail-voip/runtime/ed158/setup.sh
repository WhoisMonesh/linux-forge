#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/exp.conf
# Production configuration: exp.conf (squid-acl-policy-exp-squid | ed158)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .exp.internal
http_access allow allow_exp
# End of managed configuration (ed158)
EOF
