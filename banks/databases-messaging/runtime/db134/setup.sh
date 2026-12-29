#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/gateway.conf
# Production configuration: gateway.conf (redis-hardening-gateway-redi | db134)
# Track: databases-messaging | Environment: production
# redis instance gateway
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db134)
EOF
