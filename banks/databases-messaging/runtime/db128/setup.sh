#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/files.conf
# Production configuration: files.conf (redis-hardening-files-redis | db128)
# Track: databases-messaging | Environment: production
# redis instance files
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db128)
EOF
