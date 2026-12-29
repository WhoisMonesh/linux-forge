#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/flags.conf
# Production configuration: flags.conf (redis-hardening-flags-redis | db130)
# Track: databases-messaging | Environment: production
# redis instance flags
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db130)
EOF
