#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/hr.conf
# Production configuration: hr.conf (rabbitmq-config-hr-rabbitmq | db189)
# Track: databases-messaging | Environment: production
# rabbitmq hr
LEGACY_DRIFT_DB189
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db189)
EOF
