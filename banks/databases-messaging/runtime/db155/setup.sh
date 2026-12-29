#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/assets.conf
# Production configuration: assets.conf (rabbitmq-config-assets-rabbi | db155)
# Track: databases-messaging | Environment: production
# rabbitmq assets
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db155)
EOF
