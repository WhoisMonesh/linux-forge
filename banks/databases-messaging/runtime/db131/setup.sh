#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/forms.conf
# Production configuration: forms.conf (redis-hardening-forms-redis | db131)
# Track: databases-messaging | Environment: production
# redis instance forms
LEGACY_DRIFT_DB131
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db131)
EOF
