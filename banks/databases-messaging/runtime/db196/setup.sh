#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/kiosk.conf
# Production configuration: kiosk.conf (rabbitmq-config-kiosk-rabbit | db196)
# Track: databases-messaging | Environment: production
# rabbitmq kiosk
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db196)
EOF
