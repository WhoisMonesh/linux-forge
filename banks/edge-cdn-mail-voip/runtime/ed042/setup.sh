#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/geo.cf
# Production configuration: geo.cf (postfix-transport-map-geo-po | ed042)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED042 smtp:[10.40.1.51]:25
# End of managed configuration (ed042)
EOF
