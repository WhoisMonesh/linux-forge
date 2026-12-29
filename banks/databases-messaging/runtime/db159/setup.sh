#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/blog.conf
# Production configuration: blog.conf (rabbitmq-config-blog-rabbitm | db159)
# Track: databases-messaging | Environment: production
# rabbitmq blog
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db159)
EOF
