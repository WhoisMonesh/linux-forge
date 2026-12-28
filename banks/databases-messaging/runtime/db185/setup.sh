#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/geo.conf
# Production configuration: geo.conf (rabbitmq-config-geo-rabbitmq | db185)
# Track: databases-messaging | Environment: production
# rabbitmq geo
LEGACY_DRIFT_DB185
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db185)
EOF
