#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/forum.conf
# Production configuration: forum.conf (rabbitmq-config-forum-rabbit | db182)
# Track: databases-messaging | Environment: production
# rabbitmq forum
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db182)
EOF
