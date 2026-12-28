#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/downloads.conf
# Production configuration: downloads.conf (rabbitmq-config-downloads-ra | db172)
# Track: databases-messaging | Environment: production
# rabbitmq downloads
LEGACY_DRIFT_DB172
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db172)
EOF
