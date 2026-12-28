#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/auth.cf
# Production configuration: auth.cf (postfix-transport-map-auth-p | ed007)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED007 smtp:[10.40.1.16]:25
# End of managed configuration (ed007)
EOF
