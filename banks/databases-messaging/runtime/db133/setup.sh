#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/fraud.conf
# Production configuration: fraud.conf (redis-hardening-fraud-redis | db133)
# Track: databases-messaging | Environment: production
# redis instance fraud
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db133)
EOF
