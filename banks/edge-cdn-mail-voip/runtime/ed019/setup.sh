#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cert.cf
# Production configuration: cert.cf (postfix-transport-map-cert-p | ed019)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED019 smtp:[10.40.1.28]:25
# End of managed configuration (ed019)
EOF
