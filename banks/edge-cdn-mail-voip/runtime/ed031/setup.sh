#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/edge.cf
# Production configuration: edge.cf (postfix-transport-map-edge-p | ed031)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED031 smtp:[10.40.1.40]:25
# End of managed configuration (ed031)
EOF
