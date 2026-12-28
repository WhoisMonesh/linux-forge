#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/key.conf
# Production configuration: key.conf (squid-acl-policy-key-squid | ed180)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED180 dstdomain .key.internal
http_access allow allow_key
# End of managed configuration (ed180)
EOF
