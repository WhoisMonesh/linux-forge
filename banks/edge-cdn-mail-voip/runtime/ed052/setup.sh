#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/img.cf
# Production configuration: img.cf (postfix-transport-map-img-po | ed052)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED052 smtp:[10.40.1.61]:25
# End of managed configuration (ed052)
EOF
