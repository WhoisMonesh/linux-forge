#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/db.cf
# Production configuration: db.cf (postfix-transport-map-db-pos | ed028)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.37]:25
# End of managed configuration (ed028)
EOF
