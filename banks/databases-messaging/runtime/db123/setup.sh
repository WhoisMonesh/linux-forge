#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/email.conf
# Production configuration: email.conf (redis-hardening-email-redis | db123)
# Track: databases-messaging | Environment: production
# redis instance email
LEGACY_DRIFT_DB123
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db123)
EOF
