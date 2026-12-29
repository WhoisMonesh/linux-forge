#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/graphql.conf
# Production configuration: graphql.conf (rabbitmq-config-graphql-rabb | db186)
# Track: databases-messaging | Environment: production
# rabbitmq graphql
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db186)
EOF
