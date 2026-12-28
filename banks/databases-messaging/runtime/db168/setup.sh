#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/crm.conf
# Production configuration: crm.conf (rabbitmq-config-crm-rabbitmq | db168)
# Track: databases-messaging | Environment: production
# rabbitmq crm
LEGACY_DRIFT_DB168
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db168)
EOF
