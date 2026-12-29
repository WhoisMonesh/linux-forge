#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/grpc.conf
# Production configuration: grpc.conf (redis-hardening-grpc-redis | db137)
# Track: databases-messaging | Environment: production
# redis instance grpc
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db137)
EOF
