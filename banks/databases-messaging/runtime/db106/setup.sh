#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/audit.conf
# Production configuration: audit.conf (redis-hardening-audit-redis | db106)
# Track: databases-messaging | Environment: production
# redis instance audit
LEGACY_DRIFT_DB106
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db106)
EOF
