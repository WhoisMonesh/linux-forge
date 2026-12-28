#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/kiosk.cf
# Production configuration: kiosk.cf (postfix-transport-map-kiosk- | ed057)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED057 smtp:[10.40.1.66]:25
# End of managed configuration (ed057)
EOF
