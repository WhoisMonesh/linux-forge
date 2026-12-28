#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/jobs.conf
# Production configuration: jobs.conf (redis-hardening-jobs-redis | db145)
# Track: databases-messaging | Environment: production
# redis instance jobs
LEGACY_DRIFT_DB145
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db145)
EOF
