#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/map.cf
# Production configuration: map.cf (postfix-transport-map-map-po | ed060)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED060 smtp:[10.40.1.69]:25
# End of managed configuration (ed060)
EOF
