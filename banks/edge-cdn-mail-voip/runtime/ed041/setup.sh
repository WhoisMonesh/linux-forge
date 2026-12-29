#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/fw.cf
# Production configuration: fw.cf (postfix-transport-map-fw-pos | ed041)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.50]:25
# End of managed configuration (ed041)
EOF
