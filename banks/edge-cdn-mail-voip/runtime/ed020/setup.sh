#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/chat.cf
# Production configuration: chat.cf (postfix-transport-map-chat-p | ed020)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED020 smtp:[10.40.1.29]:25
# End of managed configuration (ed020)
EOF
