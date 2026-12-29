#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/auth.conf
# Production configuration: auth.conf (rabbitmq-config-auth-rabbitm | db157)
# Track: databases-messaging | Environment: production
# rabbitmq auth
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db157)
EOF
