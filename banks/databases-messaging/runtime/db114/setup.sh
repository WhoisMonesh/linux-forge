#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/chat.conf
# Production configuration: chat.conf (redis-hardening-chat-redis | db114)
# Track: databases-messaging | Environment: production
# redis instance chat
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db114)
EOF
