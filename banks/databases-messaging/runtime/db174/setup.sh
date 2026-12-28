#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/erp.conf
# Production configuration: erp.conf (rabbitmq-config-erp-rabbitmq | db174)
# Track: databases-messaging | Environment: production
# rabbitmq erp
LEGACY_DRIFT_DB174
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db174)
EOF
