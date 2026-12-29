#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/cms.conf
# Production configuration: cms.conf (rabbitmq-config-cms-rabbitmq | db166)
# Track: databases-messaging | Environment: production
# rabbitmq cms
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db166)
EOF
