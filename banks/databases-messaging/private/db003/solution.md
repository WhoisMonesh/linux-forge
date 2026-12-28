```bash
mkdir -p /etc/postgresql/16/main/conf.d
cat <<'EOF' > /etc/postgresql/16/main/conf.d/analytics.conf
# tuning for analytics
max_connections = 200
shared_buffers = 1GB
work_mem = 16MB
EOF
```
