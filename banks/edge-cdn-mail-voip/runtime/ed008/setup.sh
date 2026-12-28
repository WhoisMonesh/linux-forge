#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/auto.cf
# Production configuration: auto.cf (postfix-transport-map-auto-p | ed008)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED008 smtp:[10.40.1.17]:25
# End of managed configuration (ed008)
EOF
