#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/events.conf
# Production configuration: events.conf (redis-hardening-events-redis | db125)
# Track: databases-messaging | Environment: production
# redis instance events
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db125)
EOF
