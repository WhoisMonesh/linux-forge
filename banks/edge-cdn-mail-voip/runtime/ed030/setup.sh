#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/docs.cf
# Production configuration: docs.cf (postfix-transport-map-docs-p | ed030)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.39]:25
# End of managed configuration (ed030)
EOF
