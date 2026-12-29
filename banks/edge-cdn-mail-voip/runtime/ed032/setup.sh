#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/etl.cf
# Production configuration: etl.cf (postfix-transport-map-etl-po | ed032)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.41]:25
# End of managed configuration (ed032)
EOF
