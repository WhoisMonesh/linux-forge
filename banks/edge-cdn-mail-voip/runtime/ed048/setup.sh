#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/hook.cf
# Production configuration: hook.cf (postfix-transport-map-hook-p | ed048)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED048 smtp:[10.40.1.57]:25
# End of managed configuration (ed048)
EOF
