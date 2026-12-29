#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/docs.conf
# Production configuration: docs.conf (redis-hardening-docs-redis | db121)
# Track: databases-messaging | Environment: production
# redis instance docs
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db121)
EOF
