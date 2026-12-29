#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/kiosk.conf
# Production configuration: kiosk.conf (redis-hardening-kiosk-redis | db146)
# Track: databases-messaging | Environment: production
# redis instance kiosk
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db146)
EOF
