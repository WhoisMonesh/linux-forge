#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/loyalty.conf
# Production configuration: loyalty.conf (redis-hardening-loyalty-redi | db150)
# Track: databases-messaging | Environment: production
# redis instance loyalty
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db150)
EOF
