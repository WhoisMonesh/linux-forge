#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cron.cf
# Production configuration: cron.cf (postfix-transport-map-cron-p | ed026)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.35]:25
# End of managed configuration (ed026)
EOF
