#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/inventory.conf
# Production configuration: inventory.conf (redis-hardening-inventory-re | db143)
# Track: databases-messaging | Environment: production
# redis instance inventory
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db143)
EOF
