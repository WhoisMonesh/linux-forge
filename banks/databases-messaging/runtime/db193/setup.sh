#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/inventory.conf
# Production configuration: inventory.conf (rabbitmq-config-inventory-ra | db193)
# Track: databases-messaging | Environment: production
# rabbitmq inventory
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db193)
EOF
