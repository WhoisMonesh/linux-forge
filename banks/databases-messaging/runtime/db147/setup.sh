#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/ledger.conf
# Production configuration: ledger.conf (redis-hardening-ledger-redis | db147)
# Track: databases-messaging | Environment: production
# redis instance ledger
LEGACY_DRIFT_DB147
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db147)
EOF
