#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/downloads.conf
# Production configuration: downloads.conf (redis-hardening-downloads-re | db122)
# Track: databases-messaging | Environment: production
# redis instance downloads
LEGACY_DRIFT_DB122
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db122)
EOF
