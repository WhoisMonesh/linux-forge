#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/admin.conf
# Production configuration: admin.conf (redis-hardening-admin-redis | db102)
# Track: databases-messaging | Environment: production
# redis instance admin
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db102)
EOF
