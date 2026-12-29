#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/links.conf
# Production configuration: links.conf (redis-hardening-links-redis | db149)
# Track: databases-messaging | Environment: production
# redis instance links
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db149)
EOF
