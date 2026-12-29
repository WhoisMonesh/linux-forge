#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/flags.conf
# Production configuration: flags.conf (rabbitmq-config-flags-rabbit | db180)
# Track: databases-messaging | Environment: production
# rabbitmq flags
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db180)
EOF
