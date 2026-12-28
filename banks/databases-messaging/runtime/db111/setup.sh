#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/cart.conf
# Production configuration: cart.conf (redis-hardening-cart-redis | db111)
# Track: databases-messaging | Environment: production
# redis instance cart
LEGACY_DRIFT_DB111
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db111)
EOF
