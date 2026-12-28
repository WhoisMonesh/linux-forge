#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/alert.cf
# Production configuration: alert.cf (postfix-transport-map-alert- | ed003)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED003 smtp:[10.40.1.12]:25
# End of managed configuration (ed003)
EOF
