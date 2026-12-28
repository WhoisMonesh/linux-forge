#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/checkout.conf
# Production configuration: checkout.conf (rabbitmq-config-checkout-rab | db165)
# Track: databases-messaging | Environment: production
# rabbitmq checkout
LEGACY_DRIFT_DB165
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db165)
EOF
