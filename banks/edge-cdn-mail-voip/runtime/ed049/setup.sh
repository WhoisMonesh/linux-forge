#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/hr.cf
# Production configuration: hr.cf (postfix-transport-map-hr-pos | ed049)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED049 smtp:[10.40.1.58]:25
# End of managed configuration (ed049)
EOF
