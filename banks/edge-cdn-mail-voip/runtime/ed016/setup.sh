#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/calc.cf
# Production configuration: calc.cf (postfix-transport-map-calc-p | ed016)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED016 smtp:[10.40.1.25]:25
# End of managed configuration (ed016)
EOF
