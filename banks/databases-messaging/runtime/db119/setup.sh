#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/dashboard.conf
# Production configuration: dashboard.conf (redis-hardening-dashboard-re | db119)
# Track: databases-messaging | Environment: production
# redis instance dashboard
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db119)
EOF
