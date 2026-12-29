#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/accounts.conf
# Production configuration: accounts.conf (redis-hardening-accounts-red | db101)
# Track: databases-messaging | Environment: production
# redis instance accounts
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db101)
EOF
