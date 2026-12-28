```bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/legal.conf
# redis instance legal
bind 127.0.0.1
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
EOF
```
