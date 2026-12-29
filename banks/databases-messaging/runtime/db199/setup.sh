#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/links.conf
# Production configuration: links.conf (rabbitmq-config-links-rabbit | db199)
# Track: databases-messaging | Environment: production
# rabbitmq links
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db199)
EOF
