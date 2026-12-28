#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/gw.cf
# Production configuration: gw.cf (postfix-transport-map-gw-pos | ed046)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED046 smtp:[10.40.1.55]:25
# End of managed configuration (ed046)
EOF
