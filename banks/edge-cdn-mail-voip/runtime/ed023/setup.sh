#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cms.cf
# Production configuration: cms.cf (postfix-transport-map-cms-po | ed023)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.32]:25
# End of managed configuration (ed023)
EOF
