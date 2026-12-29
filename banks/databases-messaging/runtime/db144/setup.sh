#!/usr/bin/env bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/invoice.conf
# Production configuration: invoice.conf (redis-hardening-invoice-redi | db144)
# Track: databases-messaging | Environment: production
# redis instance invoice
deprecated_db_param
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
# End of managed configuration (db144)
EOF
