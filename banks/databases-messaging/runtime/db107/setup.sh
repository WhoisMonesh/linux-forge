#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/auth.conf
# Production configuration: auth.conf (redis-hardening-auth-redis | db107)
# Track: databases-messaging | Environment: production
# redis instance auth
autovacuum_off
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db107)
EOF
