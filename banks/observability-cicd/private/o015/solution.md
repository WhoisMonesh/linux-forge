```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/KafkaConsumerLag.yml
groups:
  - name: KafkaConsumerLag
    rules:
      - alert: KafkaConsumerLag
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/KafkaConsumerLag.yml
```
