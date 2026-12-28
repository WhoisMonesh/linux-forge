#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/fed.cf
# Production configuration: fed.cf (postfix-transport-map-fed-po | ed035)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED035 smtp:[10.40.1.44]:25
# End of managed configuration (ed035)
EOF
