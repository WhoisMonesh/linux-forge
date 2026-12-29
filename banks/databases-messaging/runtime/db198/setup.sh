#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/legal.conf
# Production configuration: legal.conf (rabbitmq-config-legal-rabbit | db198)
# Track: databases-messaging | Environment: production
# rabbitmq legal
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db198)
EOF
