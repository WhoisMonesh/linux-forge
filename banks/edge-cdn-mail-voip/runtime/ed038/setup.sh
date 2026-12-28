#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/flag.cf
# Production configuration: flag.cf (postfix-transport-map-flag-p | ed038)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED038 smtp:[10.40.1.47]:25
# End of managed configuration (ed038)
EOF
