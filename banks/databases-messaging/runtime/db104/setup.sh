#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/api.conf
# Production configuration: api.conf (redis-hardening-api-redis | db104)
# Track: databases-messaging | Environment: production
# redis instance api
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db104)
EOF
