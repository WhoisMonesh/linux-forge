```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/cache.conf
proxy_cache_path /var/cache/nginx
EOF
```
