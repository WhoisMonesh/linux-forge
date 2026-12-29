#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/export.conf
# Production configuration: export.conf (rabbitmq-config-export-rabbi | db176)
# Track: databases-messaging | Environment: production
# rabbitmq export
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db176)
EOF
