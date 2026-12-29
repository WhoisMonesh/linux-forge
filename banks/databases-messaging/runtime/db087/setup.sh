#!/usr/bin/env bash
mkdir -p /etc/mysql/mysql.conf.d
cat <<'EOF' > /etc/mysql/mysql.conf.d/grpc.cnf
# Production configuration: grpc.cnf (mysql-mariadb-tuning-grpc-my | db087)
# Track: databases-messaging | Environment: production
[mysqld]
deprecated_db_param
innodb_buffer_pool_size = 1G
max_connections = 250
bind-address = 127.0.0.1
# End of managed configuration (db087)
EOF
