#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/analytics.conf
# Production configuration: analytics.conf (rabbitmq-config-analytics-ra | db153)
# Track: databases-messaging | Environment: production
# rabbitmq analytics
LEGACY_DRIFT_DB153
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db153)
EOF
