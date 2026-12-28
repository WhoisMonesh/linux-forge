#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/data.cf
# Production configuration: data.cf (postfix-transport-map-data-p | ed027)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED027 smtp:[10.40.1.36]:25
# End of managed configuration (ed027)
EOF
