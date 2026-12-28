#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/cart.conf
# Production configuration: cart.conf (rabbitmq-config-cart-rabbitm | db161)
# Track: databases-messaging | Environment: production
# rabbitmq cart
LEGACY_DRIFT_DB161
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db161)
EOF
