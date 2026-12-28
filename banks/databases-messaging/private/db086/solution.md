```bash
mkdir -p /etc/mysql/mysql.conf.d
cat <<'EOF' > /etc/mysql/mysql.conf.d/graphql.cnf
[mysqld]
# graphql
innodb_buffer_pool_size = 1G
max_connections = 250
bind-address = 127.0.0.1
EOF
```
