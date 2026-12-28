#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/erp.conf
# Production configuration: erp.conf (redis-hardening-erp-redis | db124)
# Track: databases-messaging | Environment: production
# redis instance erp
LEGACY_DRIFT_DB124
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db124)
EOF
