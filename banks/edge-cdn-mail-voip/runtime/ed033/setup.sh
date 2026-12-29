#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/evt.cf
# Production configuration: evt.cf (postfix-transport-map-evt-po | ed033)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.42]:25
# End of managed configuration (ed033)
EOF
