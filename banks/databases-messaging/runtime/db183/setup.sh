#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/fraud.conf
# Production configuration: fraud.conf (rabbitmq-config-fraud-rabbit | db183)
# Track: databases-messaging | Environment: production
# rabbitmq fraud
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db183)
EOF
