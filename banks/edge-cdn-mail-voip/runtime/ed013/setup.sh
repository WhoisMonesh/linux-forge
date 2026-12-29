#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/boot.cf
# Production configuration: boot.cf (postfix-transport-map-boot-p | ed013)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.22]:25
# End of managed configuration (ed013)
EOF
