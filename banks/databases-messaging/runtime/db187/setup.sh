#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/grpc.conf
# Production configuration: grpc.conf (rabbitmq-config-grpc-rabbitm | db187)
# Track: databases-messaging | Environment: production
# rabbitmq grpc
LEGACY_DRIFT_DB187
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db187)
EOF
