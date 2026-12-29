#!/usr/bin/env bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/booking.conf
# Production configuration: booking.conf (rabbitmq-config-booking-rabb | db160)
# Track: databases-messaging | Environment: production
# rabbitmq booking
deprecated_db_param
vm_memory_high_watermark.relative = 0.6
# End of managed configuration (db160)
EOF
