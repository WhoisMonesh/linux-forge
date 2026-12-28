#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/finance.conf
# Production configuration: finance.conf (rabbitmq-config-finance-rabb | db179)
# Track: databases-messaging | Environment: production
# rabbitmq finance
LEGACY_DRIFT_DB179
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db179)
EOF
