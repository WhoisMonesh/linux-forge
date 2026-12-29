#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/forms.conf
# Production configuration: forms.conf (rabbitmq-config-forms-rabbit | db181)
# Track: databases-messaging | Environment: production
# rabbitmq forms
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db181)
EOF
