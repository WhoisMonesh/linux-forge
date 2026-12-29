#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/cdn.conf
# Production configuration: cdn.conf (rabbitmq-config-cdn-rabbitmq | db163)
# Track: databases-messaging | Environment: production
# rabbitmq cdn
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db163)
EOF
