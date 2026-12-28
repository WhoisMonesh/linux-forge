#!/usr/bin/env bash
mkdir -p /etc/mysql/mysql.conf.d
cat <<'EOF' > /etc/mysql/mysql.conf.d/invoice.cnf
# Production configuration: invoice.cnf (mysql-mariadb-tuning-invoice | db094)
# Track: databases-messaging | Environment: production
[mysqld]
LEGACY_DRIFT_DB094
innodb_buffer_pool_size = 1G
max_connections = 250
bind-address = 127.0.0.1
# End of managed configuration (db094)
EOF
