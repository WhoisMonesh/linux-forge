#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/cart.conf
# Production configuration: cart.conf (squid-acl-policy-cart-squid | ed141)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED141 dstdomain .cart.internal
http_access allow allow_cart
# End of managed configuration (ed141)
EOF
