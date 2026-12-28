```bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/checkout.properties
# kafka topic checkout
log.retention.hours=168
compression.type=lz4
num.partitions=6
EOF
```
