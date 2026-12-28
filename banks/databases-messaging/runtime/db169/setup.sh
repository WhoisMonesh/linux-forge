#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/dashboard.conf
# Production configuration: dashboard.conf (rabbitmq-config-dashboard-ra | db169)
# Track: databases-messaging | Environment: production
# rabbitmq dashboard
LEGACY_DRIFT_DB169
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db169)
EOF
