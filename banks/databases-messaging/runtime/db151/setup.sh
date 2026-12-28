#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/accounts.conf
# Production configuration: accounts.conf (rabbitmq-config-accounts-rab | db151)
# Track: databases-messaging | Environment: production
# rabbitmq accounts
LEGACY_DRIFT_DB151
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db151)
EOF
