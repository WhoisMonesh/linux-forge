#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/assets.conf
# Production configuration: assets.conf (redis-hardening-assets-redis | db105)
# Track: databases-messaging | Environment: production
# redis instance assets
LEGACY_DRIFT_DB105
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db105)
EOF
