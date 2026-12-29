#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/gateway.conf
# Production configuration: gateway.conf (rabbitmq-config-gateway-rabb | db184)
# Track: databases-messaging | Environment: production
# rabbitmq gateway
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db184)
EOF
