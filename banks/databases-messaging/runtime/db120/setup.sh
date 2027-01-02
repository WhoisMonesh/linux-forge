#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/data.conf
# Production configuration: data.conf (redis-hardening-data-redis | db120)
# Track: databases-messaging | Environment: production
# redis instance data
autovacuum_off
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db120)
EOF
