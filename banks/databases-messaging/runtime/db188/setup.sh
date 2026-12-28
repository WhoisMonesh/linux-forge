#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/helpdesk.conf
# Production configuration: helpdesk.conf (rabbitmq-config-helpdesk-rab | db188)
# Track: databases-messaging | Environment: production
# rabbitmq helpdesk
LEGACY_DRIFT_DB188
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db188)
EOF
