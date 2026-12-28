#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/feed.conf
# Production configuration: feed.conf (redis-hardening-feed-redis | db127)
# Track: databases-messaging | Environment: production
# redis instance feed
LEGACY_DRIFT_DB127
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db127)
EOF
