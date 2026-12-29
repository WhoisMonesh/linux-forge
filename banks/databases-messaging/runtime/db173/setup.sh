#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/email.conf
# Production configuration: email.conf (rabbitmq-config-email-rabbit | db173)
# Track: databases-messaging | Environment: production
# rabbitmq email
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db173)
EOF
