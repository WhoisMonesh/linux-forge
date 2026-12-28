#!/usr/bin/env bash
mkdir -p /etc/mysql/mysql.conf.d
cat <<'EOF' > /etc/mysql/mysql.conf.d/hr.cnf
# Production configuration: hr.cnf (mysql-mariadb-tuning-hr-mysq | db089)
# Track: databases-messaging | Environment: production
[mysqld]
LEGACY_DRIFT_DB089
innodb_buffer_pool_size = 1G
max_connections = 250
bind-address = 127.0.0.1
# End of managed configuration (db089)
EOF
