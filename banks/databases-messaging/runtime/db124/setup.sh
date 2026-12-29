#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/erp.conf
# Production configuration: erp.conf (redis-hardening-erp-redis | db124)
# Track: databases-messaging | Environment: production
# redis instance erp
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db124)
EOF
