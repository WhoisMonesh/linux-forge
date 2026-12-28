```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/RabbitMQQueueBacklog.yml
groups:
  - name: RabbitMQQueueBacklog
    rules:
      - alert: RabbitMQQueueBacklog
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/RabbitMQQueueBacklog.yml
```
