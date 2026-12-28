#!/usr/bin/env bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/cart.cf
# Production configuration: cart.cf (postfix-transport-map-cart-p | ed017)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED017 smtp:[10.40.1.26]:25
# End of managed configuration (ed017)
EOF
