#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/crm.conf
# Production configuration: crm.conf (redis-hardening-crm-redis | db118)
# Track: databases-messaging | Environment: production
# redis instance crm
LEGACY_DRIFT_DB118
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db118)
EOF
