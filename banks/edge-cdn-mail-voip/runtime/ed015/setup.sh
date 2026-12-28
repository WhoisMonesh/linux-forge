#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cache.cf
# Production configuration: cache.cf (postfix-transport-map-cache- | ed015)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED015 smtp:[10.40.1.24]:25
# End of managed configuration (ed015)
EOF
