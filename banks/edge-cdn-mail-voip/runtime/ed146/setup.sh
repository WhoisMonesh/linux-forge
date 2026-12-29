#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cli.conf
# Production configuration: cli.conf (squid-acl-policy-cli-squid | ed146)
# Track: edge-cdn-mail-voip | Environment: production
acl old_relay_target dstdomain .cli.internal
http_access allow allow_cli
# End of managed configuration (ed146)
EOF
