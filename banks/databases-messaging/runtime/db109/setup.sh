#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/blog.conf
# Production configuration: blog.conf (redis-hardening-blog-redis | db109)
# Track: databases-messaging | Environment: production
# redis instance blog
LEGACY_DRIFT_DB109
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db109)
EOF
