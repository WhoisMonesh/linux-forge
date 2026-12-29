#!/usr/bin/env bash
mkdir -p /etc/mysql/mysql.conf.d
cat <<'EOF' > /etc/mysql/mysql.conf.d/helpdesk.cnf
# Production configuration: helpdesk.cnf (mysql-mariadb-tuning-helpdes | db088)
# Track: databases-messaging | Environment: production
[mysqld]
deprecated_db_param
innodb_buffer_pool_size = 1G
max_connections = 250
bind-address = 127.0.0.1
# End of managed configuration (db088)
EOF
