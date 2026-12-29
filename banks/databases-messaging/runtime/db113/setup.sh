#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/cdn.conf
# Production configuration: cdn.conf (redis-hardening-cdn-redis | db113)
# Track: databases-messaging | Environment: production
# redis instance cdn
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db113)
EOF
