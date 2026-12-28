#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/images.conf
# Production configuration: images.conf (redis-hardening-images-redis | db141)
# Track: databases-messaging | Environment: production
# redis instance images
LEGACY_DRIFT_DB141
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db141)
EOF
