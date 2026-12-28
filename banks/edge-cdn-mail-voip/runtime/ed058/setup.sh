#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/log.cf
# Production configuration: log.cf (postfix-transport-map-log-po | ed058)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED058 smtp:[10.40.1.67]:25
# End of managed configuration (ed058)
EOF
