#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/catalog.conf
# Production configuration: catalog.conf (redis-hardening-catalog-redi | db112)
# Track: databases-messaging | Environment: production
# redis instance catalog
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db112)
EOF
