#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/legal.conf
# Production configuration: legal.conf (redis-hardening-legal-redis | db148)
# Track: databases-messaging | Environment: production
# redis instance legal
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db148)
EOF
