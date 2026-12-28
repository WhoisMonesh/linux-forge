#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/api.cf
# Production configuration: api.cf (postfix-transport-map-api-po | ed004)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED004 smtp:[10.40.1.13]:25
# End of managed configuration (ed004)
EOF
