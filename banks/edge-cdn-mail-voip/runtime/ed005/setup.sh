#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/app.cf
# Production configuration: app.cf (postfix-transport-map-app-po | ed005)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED005 smtp:[10.40.1.14]:25
# End of managed configuration (ed005)
EOF
