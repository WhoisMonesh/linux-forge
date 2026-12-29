#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/images.conf
# Production configuration: images.conf (rabbitmq-config-images-rabbi | db191)
# Track: databases-messaging | Environment: production
# rabbitmq images
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db191)
EOF
