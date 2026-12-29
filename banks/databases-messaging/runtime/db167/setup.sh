#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/config.conf
# Production configuration: config.conf (rabbitmq-config-config-rabbi | db167)
# Track: databases-messaging | Environment: production
# rabbitmq config
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db167)
EOF
