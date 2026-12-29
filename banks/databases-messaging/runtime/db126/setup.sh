#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/export.conf
# Production configuration: export.conf (redis-hardening-export-redis | db126)
# Track: databases-messaging | Environment: production
# redis instance export
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db126)
EOF
