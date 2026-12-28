#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cart
# Scheduled maintenance for cart
INVALID_CRON root /usr/local/bin/cart.sh
EOF
