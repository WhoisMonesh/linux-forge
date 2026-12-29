#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/adm.cf
# Production configuration: adm.cf (postfix-transport-map-adm-po | ed002)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.11]:25
# End of managed configuration (ed002)
EOF
