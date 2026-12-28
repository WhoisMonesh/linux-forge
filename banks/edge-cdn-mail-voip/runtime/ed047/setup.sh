#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/ha.cf
# Production configuration: ha.cf (postfix-transport-map-ha-pos | ed047)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED047 smtp:[10.40.1.56]:25
# End of managed configuration (ed047)
EOF
