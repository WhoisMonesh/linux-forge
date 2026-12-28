```bash
mkdir -p /etc/php/8.3/fpm/pool.d
cat <<'EOF' > /etc/php/8.3/fpm/pool.d/identity.conf
[identity]
user = www-data
group = www-data
listen = 127.0.0.1:8780
pm = dynamic
pm.max_children = 25
EOF
```
