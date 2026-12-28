```bash
mkdir -p /etc/rabbitmq/conf.d
cat <<'EOF' > /etc/rabbitmq/conf.d/billing.conf
# rabbitmq billing
listeners.tcp.default = 5672
vm_memory_high_watermark.relative = 0.6
EOF
```
