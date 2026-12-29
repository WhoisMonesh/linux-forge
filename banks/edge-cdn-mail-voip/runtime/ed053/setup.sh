#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/ing.cf
# Production configuration: ing.cf (postfix-transport-map-ing-po | ed053)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.62]:25
# End of managed configuration (ed053)
EOF
