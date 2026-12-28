```bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/grpc.conf
[grpc]
user = www-data
group = www-data
listen = 127.0.0.1:8777
pm = dynamic
pm.max_children = 25
EOF
```
