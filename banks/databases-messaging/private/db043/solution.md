```bash
mkdir -p /etc/postgresql/16/main/conf.d
cat <<'EOF' > /etc/postgresql/16/main/conf.d/inventory.conf
# tuning for inventory
max_connections = 200
shared_buffers = 1GB
work_mem = 16MB
EOF
```
