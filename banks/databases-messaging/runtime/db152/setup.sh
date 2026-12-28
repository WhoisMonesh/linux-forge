#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/admin.conf
# Production configuration: admin.conf (rabbitmq-config-admin-rabbit | db152)
# Track: databases-messaging | Environment: production
# rabbitmq admin
LEGACY_DRIFT_DB152
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db152)
EOF
