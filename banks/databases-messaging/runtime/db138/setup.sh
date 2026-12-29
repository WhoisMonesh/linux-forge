#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/helpdesk.conf
# Production configuration: helpdesk.conf (redis-hardening-helpdesk-red | db138)
# Track: databases-messaging | Environment: production
# redis instance helpdesk
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db138)
EOF
