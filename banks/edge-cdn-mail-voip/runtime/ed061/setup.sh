#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/mesh.cf
# Production configuration: mesh.cf (postfix-transport-map-mesh-p | ed061)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED061 smtp:[10.40.1.70]:25
# End of managed configuration (ed061)
EOF
