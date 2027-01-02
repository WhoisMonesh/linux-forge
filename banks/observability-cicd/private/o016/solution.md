```bash
grep -n 'alert: UnconfiguredServiceAlert_o016' /opt/prometheus/alerts/RabbitMQQueueBacklog.yml
sed -i 's|alert: UnconfiguredServiceAlert_o016|alert: RabbitMQQueueBacklog|g' /opt/prometheus/alerts/RabbitMQQueueBacklog.yml
promtool check config /opt/prometheus/alerts/RabbitMQQueueBacklog.yml
cat /opt/prometheus/alerts/RabbitMQQueueBacklog.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/RabbitMQQueueBacklog.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
