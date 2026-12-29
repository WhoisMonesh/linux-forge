#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/billing.conf
# Production configuration: billing.conf (rabbitmq-config-billing-rabb | db158)
# Track: databases-messaging | Environment: production
# rabbitmq billing
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db158)
EOF
