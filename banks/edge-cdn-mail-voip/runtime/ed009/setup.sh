#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/bak.cf
# Production configuration: bak.cf (postfix-transport-map-bak-po | ed009)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED009 smtp:[10.40.1.18]:25
# End of managed configuration (ed009)
EOF
