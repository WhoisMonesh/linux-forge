#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/blob.cf
# Production configuration: blob.cf (postfix-transport-map-blob-p | ed012)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED012 smtp:[10.40.1.21]:25
# End of managed configuration (ed012)
EOF
