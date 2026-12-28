#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/idx.cf
# Production configuration: idx.cf (postfix-transport-map-idx-po | ed051)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED051 smtp:[10.40.1.60]:25
# End of managed configuration (ed051)
EOF
