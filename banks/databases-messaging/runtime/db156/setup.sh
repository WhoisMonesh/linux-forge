#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/audit.conf
# Production configuration: audit.conf (rabbitmq-config-audit-rabbit | db156)
# Track: databases-messaging | Environment: production
# rabbitmq audit
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db156)
EOF
