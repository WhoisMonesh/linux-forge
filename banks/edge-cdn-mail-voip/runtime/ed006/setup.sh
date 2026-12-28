#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/arch.cf
# Production configuration: arch.cf (postfix-transport-map-arch-p | ed006)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED006 smtp:[10.40.1.15]:25
# End of managed configuration (ed006)
EOF
