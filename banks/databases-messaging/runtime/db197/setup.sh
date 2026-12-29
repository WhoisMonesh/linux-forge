#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/ledger.conf
# Production configuration: ledger.conf (rabbitmq-config-ledger-rabbi | db197)
# Track: databases-messaging | Environment: production
# rabbitmq ledger
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db197)
EOF
