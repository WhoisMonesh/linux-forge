```bash
mkdir -p /etc/kafka/configs
cat <<'EOF' > /etc/kafka/configs/ingest.properties
# kafka topic ingest
log.retention.hours=168
compression.type=lz4
num.partitions=6
EOF
```
