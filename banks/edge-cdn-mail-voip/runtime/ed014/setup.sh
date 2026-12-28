#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/bus.cf
# Production configuration: bus.cf (postfix-transport-map-bus-po | ed014)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED014 smtp:[10.40.1.23]:25
# End of managed configuration (ed014)
EOF
