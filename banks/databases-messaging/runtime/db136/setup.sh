#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/graphql.conf
# Production configuration: graphql.conf (redis-hardening-graphql-redi | db136)
# Track: databases-messaging | Environment: production
# redis instance graphql
LEGACY_DRIFT_DB136
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db136)
EOF
