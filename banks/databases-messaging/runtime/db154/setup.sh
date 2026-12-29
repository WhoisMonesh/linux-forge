#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/api.conf
# Production configuration: api.conf (rabbitmq-config-api-rabbitmq | db154)
# Track: databases-messaging | Environment: production
# rabbitmq api
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db154)
EOF
