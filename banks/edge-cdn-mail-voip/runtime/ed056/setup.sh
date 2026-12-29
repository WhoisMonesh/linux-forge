#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/key.cf
# Production configuration: key.cf (postfix-transport-map-key-po | ed056)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.65]:25
# End of managed configuration (ed056)
EOF
