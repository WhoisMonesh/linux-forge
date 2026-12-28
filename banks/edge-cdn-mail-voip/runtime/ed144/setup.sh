#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/chat.conf
# Production configuration: chat.conf (squid-acl-policy-chat-squid | ed144)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED144 dstdomain .chat.internal
http_access allow allow_chat
# End of managed configuration (ed144)
EOF
