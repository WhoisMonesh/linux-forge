#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/batch.cf
# Production configuration: batch.cf (postfix-transport-map-batch- | ed010)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.19]:25
# End of managed configuration (ed010)
EOF
