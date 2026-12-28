#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/core.cf
# Production configuration: core.cf (postfix-transport-map-core-p | ed024)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED024 smtp:[10.40.1.33]:25
# End of managed configuration (ed024)
EOF
