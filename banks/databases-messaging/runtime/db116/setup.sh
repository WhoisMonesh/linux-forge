#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/cms.conf
# Production configuration: cms.conf (redis-hardening-cms-redis | db116)
# Track: databases-messaging | Environment: production
# redis instance cms
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db116)
EOF
