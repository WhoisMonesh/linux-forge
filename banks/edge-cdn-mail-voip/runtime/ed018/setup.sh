#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cdn.cf
# Production configuration: cdn.cf (postfix-transport-map-cdn-po | ed018)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED018 smtp:[10.40.1.27]:25
# End of managed configuration (ed018)
EOF
