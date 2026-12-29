#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/chat.conf
# Production configuration: chat.conf (rabbitmq-config-chat-rabbitm | db164)
# Track: databases-messaging | Environment: production
# rabbitmq chat
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db164)
EOF
