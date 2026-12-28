#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/loyalty.conf
# Production configuration: loyalty.conf (rabbitmq-config-loyalty-rabb | db200)
# Track: databases-messaging | Environment: production
# rabbitmq loyalty
LEGACY_DRIFT_DB200
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db200)
EOF
