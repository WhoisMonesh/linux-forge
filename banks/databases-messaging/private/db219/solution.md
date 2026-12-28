```bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/dashboard.properties
# kafka topic dashboard
log.retention.hours=168
compression.type=lz4
num.partitions=6
EOF
```
