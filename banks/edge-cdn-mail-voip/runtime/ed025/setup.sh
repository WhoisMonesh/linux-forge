#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/crm.cf
# Production configuration: crm.cf (postfix-transport-map-crm-po | ed025)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED025 smtp:[10.40.1.34]:25
# End of managed configuration (ed025)
EOF
