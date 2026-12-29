#!/usr/bin/env bash
mkdir -p /etc/mysql/mysql.conf.d
cat <<'EOF' > /etc/mysql/mysql.conf.d/ingest.cnf
# Production configuration: ingest.cnf (mysql-mariadb-tuning-ingest- | db092)
# Track: databases-messaging | Environment: production
[mysqld]
deprecated_db_param
innodb_buffer_pool_size = 1G
max_connections = 250
bind-address = 127.0.0.1
# End of managed configuration (db092)
EOF
