#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/booking.conf
# Production configuration: booking.conf (redis-hardening-booking-redi | db110)
# Track: databases-messaging | Environment: production
# redis instance booking
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db110)
EOF
