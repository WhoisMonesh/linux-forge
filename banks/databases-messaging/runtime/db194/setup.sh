#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/invoice.conf
# Production configuration: invoice.conf (rabbitmq-config-invoice-rabb | db194)
# Track: databases-messaging | Environment: production
# rabbitmq invoice
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db194)
EOF
