#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/finance.conf
# Production configuration: finance.conf (redis-hardening-finance-redi | db129)
# Track: databases-messaging | Environment: production
# redis instance finance
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db129)
EOF
