#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/hr.conf
# Production configuration: hr.conf (redis-hardening-hr-redis | db139)
# Track: databases-messaging | Environment: production
# redis instance hr
LEGACY_DRIFT_DB139
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db139)
EOF
