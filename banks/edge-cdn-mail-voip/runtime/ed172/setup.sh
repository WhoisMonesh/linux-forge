#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/hook.conf
# Production configuration: hook.conf (squid-acl-policy-hook-squid | ed172)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED172 dstdomain .hook.internal
http_access allow allow_hook
# End of managed configuration (ed172)
EOF
