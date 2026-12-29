#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/files.conf
# Production configuration: files.conf (rabbitmq-config-files-rabbit | db178)
# Track: databases-messaging | Environment: production
# rabbitmq files
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db178)
EOF
