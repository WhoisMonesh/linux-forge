#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/events.conf
# Production configuration: events.conf (rabbitmq-config-events-rabbi | db175)
# Track: databases-messaging | Environment: production
# rabbitmq events
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db175)
EOF
