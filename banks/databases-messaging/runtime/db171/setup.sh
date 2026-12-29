#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/docs.conf
# Production configuration: docs.conf (rabbitmq-config-docs-rabbitm | db171)
# Track: databases-messaging | Environment: production
# rabbitmq docs
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db171)
EOF
