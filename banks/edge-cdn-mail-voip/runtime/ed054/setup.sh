#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/inv.cf
# Production configuration: inv.cf (postfix-transport-map-inv-po | ed054)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED054 smtp:[10.40.1.63]:25
# End of managed configuration (ed054)
EOF
