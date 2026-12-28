```bash
mkdir -p /etc/mysql/mysql.conf.d
cat <<'EOF' > /etc/mysql/mysql.conf.d/analytics.cnf
[mysqld]
# analytics
innodb_buffer_pool_size = 1G
max_connections = 250
bind-address = 127.0.0.1
EOF
```
