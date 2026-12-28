#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/ci.cf
# Production configuration: ci.cf (postfix-transport-map-ci-pos | ed021)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED021 smtp:[10.40.1.30]:25
# End of managed configuration (ed021)
EOF
