#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/ingest.conf
# Production configuration: ingest.conf (redis-hardening-ingest-redis | db142)
# Track: databases-messaging | Environment: production
# redis instance ingest
LEGACY_DRIFT_DB142
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db142)
EOF
