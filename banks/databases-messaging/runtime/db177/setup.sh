#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/feed.conf
# Production configuration: feed.conf (rabbitmq-config-feed-rabbitm | db177)
# Track: databases-messaging | Environment: production
# rabbitmq feed
LEGACY_DRIFT_DB177
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db177)
EOF
