#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/finance.conf
# Production configuration: finance.conf (rabbitmq-config-finance-rabb | db179)
# Track: databases-messaging | Environment: production
# rabbitmq finance
autovacuum_off
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db179)
EOF
