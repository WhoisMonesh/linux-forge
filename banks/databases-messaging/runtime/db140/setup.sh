#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/identity.conf
# Production configuration: identity.conf (redis-hardening-identity-red | db140)
# Track: databases-messaging | Environment: production
# redis instance identity
LEGACY_DRIFT_DB140
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db140)
EOF
