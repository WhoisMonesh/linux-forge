```bash
mkdir -p /etc/redis/conf.d
cat <<'EOF' > /etc/redis/conf.d/grpc.conf
# redis instance grpc
bind 127.0.0.1
protected-mode yes
maxmemory 512mb
maxmemory-policy allkeys-lru
EOF
```
