#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/mail.cf
# Production configuration: mail.cf (postfix-transport-map-mail-p | ed059)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED059 smtp:[10.40.1.68]:25
# End of managed configuration (ed059)
EOF
