```bash
mkdir -p /etc/postgresql/16/main/conf.d
cat <<'EOF' > /etc/postgresql/16/main/conf.d/downloads.conf
# tuning for downloads
max_connections = 200
shared_buffers = 1GB
work_mem = 16MB
EOF
```
