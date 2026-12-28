#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/meta.cf
# Production configuration: meta.cf (postfix-transport-map-meta-p | ed062)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED062 smtp:[10.40.1.71]:25
# End of managed configuration (ed062)
EOF
