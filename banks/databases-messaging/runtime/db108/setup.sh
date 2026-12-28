#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/billing.conf
# Production configuration: billing.conf (redis-hardening-billing-redi | db108)
# Track: databases-messaging | Environment: production
# redis instance billing
LEGACY_DRIFT_DB108
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db108)
EOF
