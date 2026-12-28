```bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/dashboard.conf
# rabbitmq dashboard
listeners.tcp.default = 5672
vm_memory_high_watermark.relative = 0.6
EOF
```
