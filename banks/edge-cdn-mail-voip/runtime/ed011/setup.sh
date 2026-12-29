#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/bill.cf
# Production configuration: bill.cf (postfix-transport-map-bill-p | ed011)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target smtp:[10.40.1.20]:25
# End of managed configuration (ed011)
EOF
