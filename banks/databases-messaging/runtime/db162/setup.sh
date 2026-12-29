#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/catalog.conf
# Production configuration: catalog.conf (rabbitmq-config-catalog-rabb | db162)
# Track: databases-messaging | Environment: production
# rabbitmq catalog
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db162)
EOF
