#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/analytics.conf
# Production configuration: analytics.conf (redis-hardening-analytics-re | db103)
# Track: databases-messaging | Environment: production
# redis instance analytics
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db103)
EOF
