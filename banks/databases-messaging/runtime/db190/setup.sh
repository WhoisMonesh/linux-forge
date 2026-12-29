#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/identity.conf
# Production configuration: identity.conf (rabbitmq-config-identity-rab | db190)
# Track: databases-messaging | Environment: production
# rabbitmq identity
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db190)
EOF
