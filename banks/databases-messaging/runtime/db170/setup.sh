#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/data.conf
# Production configuration: data.conf (rabbitmq-config-data-rabbitm | db170)
# Track: databases-messaging | Environment: production
# rabbitmq data
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db170)
EOF
