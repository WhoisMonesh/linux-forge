#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/checkout.conf
# Production configuration: checkout.conf (redis-hardening-checkout-red | db115)
# Track: databases-messaging | Environment: production
# redis instance checkout
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db115)
EOF
