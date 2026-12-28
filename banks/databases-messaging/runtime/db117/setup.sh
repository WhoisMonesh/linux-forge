#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/config.conf
# Production configuration: config.conf (redis-hardening-config-redis | db117)
# Track: databases-messaging | Environment: production
# redis instance config
LEGACY_DRIFT_DB117
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db117)
EOF
