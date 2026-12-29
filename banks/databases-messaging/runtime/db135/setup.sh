#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/geo.conf
# Production configuration: geo.conf (redis-hardening-geo-redis | db135)
# Track: databases-messaging | Environment: production
# redis instance geo
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db135)
EOF
