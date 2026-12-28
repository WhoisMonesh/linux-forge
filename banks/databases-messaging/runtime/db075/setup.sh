#!/usr/bin/env bash
mkdir -p /etc/mysql/mysql.conf.d
cat <<'EOF' > /etc/mysql/mysql.conf.d/events.cnf
# Production configuration: events.cnf (mysql-mariadb-tuning-events- | db075)
# Track: databases-messaging | Environment: production
[mysqld]
LEGACY_DRIFT_DB075
innodb_buffer_pool_size = 1G
max_connections = 250
bind-address = 127.0.0.1
# End of managed configuration (db075)
EOF
