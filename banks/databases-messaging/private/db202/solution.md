```bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/admin.properties
# kafka topic admin
log.retention.hours=168
compression.type=lz4
num.partitions=6
EOF
```
