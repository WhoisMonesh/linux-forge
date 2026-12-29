#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/cart.conf
# Production configuration: cart.conf (rabbitmq-config-cart-rabbitm | db161)
# Track: databases-messaging | Environment: production
# rabbitmq cart
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db161)
EOF
