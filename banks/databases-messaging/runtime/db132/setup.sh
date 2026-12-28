#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/forum.conf
# Production configuration: forum.conf (redis-hardening-forum-redis | db132)
# Track: databases-messaging | Environment: production
# redis instance forum
LEGACY_DRIFT_DB132
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db132)
EOF
